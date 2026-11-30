
import { useEffect, useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import FacilityHeader from '../components/FacilityHeader'
import { getFacilityIssue, deleteFacilityIssue } from '../api'
import './IssueDetails.css'

function formatDate(date) {
  if (!date) return '—'

  return new Date(date).toLocaleString('en-PH', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: 'numeric',
    minute: '2-digit',
  })
}

function DetailItem({ label, value }) {
  return (
    <div className="issue-detail-item">
      <span>{label}</span>
      <strong>{value || 'Not provided'}</strong>
    </div>
  )
}

function IssueDetails() {
  const { id } = useParams()
  const navigate = useNavigate()

  const [issue, setIssue] = useState(null)
  const [loading, setLoading] = useState(true)
  const [deleting, setDeleting] = useState(false)
  const [error, setError] = useState('')
  const [deleteError, setDeleteError] = useState('')

  useEffect(() => {
    let ignore = false

    async function loadIssue() {
      try {
        setLoading(true)
        setError('')

        const data = await getFacilityIssue(id)

        if (!ignore) {
          setIssue(data)
        }
      } catch (err) {
        if (!ignore) {
          setError(err.message || 'Unable to load issue details.')
        }
      } finally {
        if (!ignore) {
          setLoading(false)
        }
      }
    }

    loadIssue()

    return () => {
      ignore = true
    }
  }, [id])

  async function handleDelete() {
    const confirmed = window.confirm(
      `Are you sure you want to delete Issue #${issue.issue_id}? This action cannot be undone.`
    )

    if (!confirmed) return

    try {
      setDeleting(true)
      setDeleteError('')

      await deleteFacilityIssue(issue.issue_id)

      navigate('/facility-issues')
    } catch (err) {
      if (err.status === 409) {
        setDeleteError(
          'This issue cannot be deleted because it has linked assignments or photos.'
        )
      } else {
        setDeleteError(err.message || 'Unable to delete this issue.')
      }

      setDeleting(false)
    }
  }

  return (
    <div className="facility-page">
      <FacilityHeader />

      <main className="facility-main">
        <section className="facility-card issue-details-card">

          <Link
            to="/facility-issues"
            className="back-to-issues"
          >
            ← Back to Facility Issues
          </Link>

          {loading && (
            <div className="facility-message">
              Loading issue details...
            </div>
          )}

          {!loading && error && (
            <div className="facility-error" role="alert">
              <h3>Unable to load issue</h3>
              <p>{error}</p>
            </div>
          )}

          {!loading && !error && issue && (
            <>
              <div className="issue-details-heading">
                <div>
                  <p className="facility-eyebrow">
                    PARTIDO STATE UNIVERSITY
                  </p>

                  <h1>Facility Issue Details</h1>

                  <p>
                    Complete information about the reported
                    campus facility issue.
                  </p>
                </div>

                <div className="issue-detail-actions">
                  <Link
                    to={`/facility-issues/${issue.issue_id}/edit`}
                    className="edit-issue-button"
                  >
                    Edit Issue
                  </Link>

                  <button
                    type="button"
                    className="delete-issue-button"
                    onClick={handleDelete}
                    disabled={deleting}
                  >
                    {deleting ? 'Deleting...' : 'Delete Issue'}
                  </button>
                </div>

                <span className="issue-detail-reference">
                  ISSUE #{issue.issue_id}
                </span>
              </div>

              {deleteError && (
                <div className="facility-error" role="alert">
                  <p>{deleteError}</p>
                </div>
              )}

              <div className="issue-detail-status">
                <div>
                  <span>Current Status</span>
                  <strong>{issue.status}</strong>
                </div>

                <div>
                  <span>Priority</span>
                  <strong>{issue.priority}</strong>
                </div>
              </div>

              <section className="issue-detail-section">
                <h2>Issue Information</h2>

                <div className="issue-detail-grid">
                  <DetailItem label="Facility Name" value={issue.facility_name} />
                  <DetailItem label="Facility Identifier" value={issue.facility_identifier} />
                  <DetailItem label="Issue Category" value={issue.issue_category} />
                  <DetailItem label="Specific Area" value={issue.specific_area} />
                </div>

                <div className="issue-description-box">
                  <span>Description</span>
                  <p>{issue.description}</p>
                </div>
              </section>

              <section className="issue-detail-section">
                <h2>Location Information</h2>

                <div className="issue-detail-grid">
                  <DetailItem label="Building" value={issue.building_name} />
                  <DetailItem label="Floor" value={issue.floor_number} />
                  <DetailItem label="Room" value={issue.room_name} />
                </div>
              </section>

              <section className="issue-detail-section">
                <h2>Reporter Information</h2>

                <div className="issue-detail-grid">
                  <DetailItem label="Reported By" value={issue.reporter_name} />
                  <DetailItem
                    label="Date Reported"
                    value={formatDate(issue.reported_at)}
                  />
                </div>
              </section>

              <section className="issue-detail-section">
                <h2>Additional Information</h2>

                <div className="issue-detail-grid">
                  <DetailItem
                    label="Last Updated"
                    value={formatDate(issue.updated_at)}
                  />
                  <DetailItem
                    label="Resolved Date"
                    value={formatDate(issue.resolved_at)}
                  />
                  <DetailItem
                    label="Reviewed Date"
                    value={formatDate(issue.reviewed_at)}
                  />
                  <DetailItem
                    label="Admin Feedback"
                    value={issue.admin_feedback}
                  />
                  <DetailItem
                    label="Duplicate Reference"
                    value={
                      issue.duplicate_of_issue_id
                        ? `Issue #${issue.duplicate_of_issue_id}`
                        : null
                    }
                  />
                </div>
              </section>
            </>
          )}

        </section>
      </main>
    </div>
  )
}

export default IssueDetails
