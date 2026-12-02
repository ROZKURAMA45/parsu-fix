
import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import FacilityHeader from '../components/FacilityHeader'
import { getFacilityIssues } from '../api'
import './FacilityIssues.css'

function FacilityIssues() {
  const [issues, setIssues] = useState([])
  const [search, setSearch] = useState('')
  const [status, setStatus] = useState('')
  const [priority, setPriority] = useState('')

  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [refreshKey, setRefreshKey] = useState(0)

  useEffect(() => {
    let ignore = false

    async function loadIssues() {
      try {
        setLoading(true)
        setError('')

        const data = await getFacilityIssues({
          q: search,
          status,
          priority,
        })

        if (!ignore) {
          setIssues(data)
        }
      } catch (err) {
        if (!ignore) {
          setError(err.message || 'Unable to load facility issues.')
        }
      } finally {
        if (!ignore) {
          setLoading(false)
        }
      }
    }

    loadIssues()

    return () => {
      ignore = true
    }
  }, [search, status, priority, refreshKey])

  function formatDate(date) {
    if (!date) return '—'

    return new Date(date).toLocaleDateString('en-PH', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
    })
  }

  return (
    <div className="facility-page">
      <FacilityHeader />

      <main className="facility-main">
        <section className="facility-card">

          <div className="facility-page-heading">
            <div>
              <p className="facility-eyebrow">
                PARTIDO STATE UNIVERSITY
              </p>

              <h1>Facility Issues</h1>

              <p className="facility-subtitle">

              Report campus facility problems and track their progress with ParSuFix. 
              Your report helps make our campus a better place.
              </p>
            </div>

           <Link
             to="/facility-issues/new"
             className="facility-add-button"
              >
             + Add New Issue
          </Link>
          </div>

          <div className="facility-toolbar">

            <label className="facility-search">
              <span>Search facility issues</span>

              <input
                type="search"
                value={search}
                onChange={(event) => setSearch(event.target.value)}
                placeholder="Search facility, description, reporter, or location..."
              />
            </label>

            <label className="facility-filter">
              <span>Filter by status</span>

              <select
                value={status}
                onChange={(event) => setStatus(event.target.value)}
              >
                <option value="">All Status</option>
                <option value="Pending Review">Pending Review</option>
                <option value="Pending">Pending</option>
                <option value="Assigned">Assigned</option>
                <option value="Awaiting Acceptance">Awaiting Acceptance</option>
                <option value="Accepted">Accepted</option>
                <option value="Declined">Declined</option>
                <option value="In Progress">In Progress</option>
                <option value="Rework">Rework</option>
                <option value="Awaiting Admin Verification">
                  Awaiting Admin Verification
                </option>
                <option value="Completed">Completed</option>
                <option value="Cancelled">Cancelled</option>
                <option value="Duplicate">Duplicate</option>
              </select>
            </label>

            <label className="facility-filter">
              <span>Filter by priority</span>

              <select
                value={priority}
                onChange={(event) => setPriority(event.target.value)}
              >
                <option value="">All Priorities</option>
                <option value="Low">Low</option>
                <option value="Medium">Medium</option>
                <option value="High">High</option>
              </select>
            </label>

          </div>

          <div className="facility-record-heading">
            <div>
              <h2>Facility Issue Records</h2>
              <p>View and manage campus facility reports.</p>
            </div>

            {!loading && !error && (
              <span className="facility-record-count">
                {issues.length} Records
              </span>
            )}
          </div>

          {loading && (
            <div className="facility-message">
              Loading facility issues...
            </div>
          )}

          {!loading && error && (
            <div className="facility-error" role="alert">
              <strong>Unable to load records</strong>
              <p>{error}</p>

              <button
                type="button"
                onClick={() => setRefreshKey((key) => key + 1)}
              >
                Try again
              </button>
            </div>
          )}

          {!loading && !error && issues.length === 0 && (
            <div className="facility-message">
              <h3>No facility issues found</h3>
              <p>
                Try another search keyword or change your filters.
              </p>
            </div>
          )}

          {!loading && !error && issues.length > 0 && (
            <div className="facility-issue-list">

              {issues.map((issue) => (
                <article
                  className="facility-issue-item"
                  key={issue.issue_id}
                >
                  <div className="issue-card-top">
                    <div>
                      <span className="issue-id">
                        ISSUE #{issue.issue_id}
                      </span>

                      <h3>{issue.facility_name}</h3>

                      <p className="issue-location">
                        {issue.building_name}
                        {' · '}
                        {issue.floor_number || 'Floor not specified'}
                        {' · '}
                        {issue.room_name || 'Room not specified'}
                      </p>
                    </div>

                    <span
                      className={`issue-status status-${issue.status
                        .toLowerCase()
                        .replace(/\s+/g, '-')}`}
                    >
                      {issue.status}
                    </span>
                  </div>

                  <p className="issue-description">
                    {issue.description}
                  </p>

                  <div className="issue-card-details">
                    <div>
                      <span>Reporter</span>
                      <strong>{issue.reporter_name}</strong>
                    </div>

                    <div>
                      <span>Category</span>
                      <strong>{issue.issue_category}</strong>
                    </div>

                    <div>
                      <span>Priority</span>
                      <strong className={`priority-${issue.priority.toLowerCase()}`}>
                        {issue.priority}
                      </strong>
                    </div>

                    <div>
                      <span>Reported Date</span>
                      <strong>{formatDate(issue.reported_at)}</strong>
                    </div>
                  </div>

                  {/* View Details Button */}
                  <div className="issue-card-actions">
                    <Link
                      to={`/facility-issues/${issue.issue_id}`}
                      className="view-issue-button"
                    >
                      View Details →
                    </Link>
                  </div>

                </article>
              ))}

            </div>
          )}

          <p className="facility-card-note">
            ParSuFix · Partido State University
          </p>

        </section>
      </main>
    </div>
  )
}

export default FacilityIssues
