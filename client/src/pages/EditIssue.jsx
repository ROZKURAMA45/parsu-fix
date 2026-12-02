
import { useEffect, useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import FacilityHeader from '../components/FacilityHeader'
import {
  getFacilityIssue,
  getLocations,
  updateFacilityIssue,
} from '../api'
import './EditIssue.css'

const PRIORITY_OPTIONS = ['Low', 'Medium', 'High']

function EditIssue() {
  const { id } = useParams()
  const navigate = useNavigate()

  const [formData, setFormData] = useState({
    reported_by: '',
    reporter_name: '',
    location_id: '',
    facility_name: '',
    facility_identifier: '',
    specific_area: '',
    issue_category: '',
    description: '',
    priority: '',
    status: '',
  })

  const [locations, setLocations] = useState([])
  const [loading, setLoading] = useState(true)
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState('')
  const [loadError, setLoadError] = useState('')
  const [success, setSuccess] = useState('')

  useEffect(() => {
    let isMounted = true

    async function loadData() {
      try {
        setLoading(true)
        setLoadError('')

        const [issue, locationList] = await Promise.all([
          getFacilityIssue(id),
          getLocations(),
        ])

        if (!isMounted) return

        setLocations(locationList)

        setFormData({
          reported_by: String(issue.reported_by ?? ''),
          reporter_name: issue.reporter_name ?? 'Unknown reporter',
          location_id: String(issue.location_id ?? ''),
          facility_name: issue.facility_name ?? '',
          facility_identifier: issue.facility_identifier ?? '',
          specific_area: issue.specific_area ?? '',
          issue_category: issue.issue_category ?? '',
          description: issue.description ?? '',
          priority: issue.priority ?? '',
          status: issue.status ?? '',
        })
      } catch (err) {
        if (isMounted) {
          setLoadError(
            err.message || 'Unable to load the facility issue.'
          )
        }
      } finally {
        if (isMounted) setLoading(false)
      }
    }

    loadData()

    return () => {
      isMounted = false
    }
  }, [id])

  function showValidationError(message) {
    setError(message)

    setTimeout(() => {
      document.querySelector('.edit-issue-error')?.scrollIntoView({
        behavior: 'smooth',
        block: 'center',
      })
    }, 100)
  }

  function handleChange(event) {
    const { name, value } = event.target
    const limitedValue = name === 'facility_name'
      ? value.slice(0, 150)
      : value

    if (name === 'facility_name' && value.length > 150) {
      event.target.value = limitedValue
    }

    setFormData((previous) => ({
      ...previous,
      [name]: limitedValue,
    }))

    if (error) setError('')
    if (success) setSuccess('')
  }

  async function handleSubmit(event) {
    event.preventDefault()

    if (saving) return

    const facilityName = formData.facility_name
      .trim()
      .split(/\s+/)
      .map((word) => (
        word
          ? word.charAt(0).toUpperCase() + word.slice(1).toLowerCase()
          : ''
      ))
      .join(' ')
    const facilityIdentifier = formData.facility_identifier.trim()
    const specificArea = formData.specific_area.trim()
    const description = formData.description.trim()

    // Required field validation
    if (!formData.location_id) {
      showValidationError('Please select a campus location.')
      return
    }

    if (!facilityName) {
      showValidationError('Please enter the facility name.')
      return
    }

    if (!formData.issue_category) {
      showValidationError('Please select an issue category.')
      return
    }

    if (!formData.priority) {
      showValidationError('Please select an issue priority.')
      return
    }

    if (!description) {
      showValidationError('Please provide a description of the facility issue.')
      return
    }

    // Character limit validation
    if (facilityName.length > 150) {
      showValidationError(
        'Facility name must not exceed 150 characters.'
      )
      return
    }

    if (facilityIdentifier.length > 100) {
      showValidationError(
        'Facility identifier must not exceed 100 characters.'
      )
      return
    }

    if (specificArea.length > 150) {
      showValidationError(
        'Specific area must not exceed 150 characters.'
      )
      return
    }

    if (description.length > 5000) {
      showValidationError(
        'Description must not exceed 5000 characters.'
      )
      return
    }

    setSaving(true)
    setError('')
    setSuccess('')

    try {
      const updatedIssue = await updateFacilityIssue(id, {
        reported_by: Number(formData.reported_by),
        location_id: Number(formData.location_id),
        facility_name: facilityName,
        facility_identifier: facilityIdentifier,
        specific_area: specificArea,
        issue_category: formData.issue_category,
        description,
        priority: formData.priority,
      })

      setSuccess('Facility issue updated successfully!')

      setTimeout(() => {
        navigate(`/facility-issues/${updatedIssue.issue_id}`, {
          replace: true,
        })
      }, 1800)
    } catch (err) {
      const validationErrors = Array.isArray(err.details)
        ? err.details.join(' ')
        : ''

      showValidationError(
        validationErrors ||
          err.message ||
          'Unable to update the facility issue.'
      )
    } finally {
      setSaving(false)
    }
  }

  if (loading) {
    return (
      <div className="edit-issue-page">
        <FacilityHeader />
        <main className="edit-issue-container">
          <p className="edit-issue-message">
            Loading facility issue...
          </p>
        </main>
      </div>
    )
  }

  if (loadError) {
    return (
      <div className="edit-issue-page">
        <FacilityHeader />
        <main className="edit-issue-container">
          <p className="edit-issue-error" role="alert">
            {loadError}
          </p>

          <Link to="/facility-issues" className="edit-issue-back">
            Back to Facility Issues
          </Link>
        </main>
      </div>
    )
  }

  return (
    <div className="edit-issue-page">
      <FacilityHeader />

      <main className="edit-issue-container">
        <section className="edit-issue-card">
          <div className="edit-issue-heading">
            <div>
              <p className="edit-issue-reference">
                ISSUE #{id}
              </p>

              <h1>Edit Facility Issue</h1>
              <p>Update the information for this facility issue.</p>
            </div>

            <Link
              to={`/facility-issues/${id}`}
              className="edit-issue-back"
            >
              Cancel
            </Link>
          </div>

          <form onSubmit={handleSubmit} noValidate>
            {success && (
              <div className="edit-issue-success" role="status">
                {success}
              </div>
            )}

            {error && (
              <div className="edit-issue-error" role="alert">
                {error}
              </div>
            )}

            <div className="edit-issue-grid">
              <div className="edit-issue-field">
                <label htmlFor="reported_by">
                  Reported By
                </label>

                <input
                  id="reported_by"
                  type="text"
                  value={formData.reporter_name}
                  disabled
                  readOnly
                />
              </div>

              <div className="edit-issue-field">
                <label htmlFor="status">
                  Status
                </label>

                <input
                  id="status"
                  type="text"
                  value={formData.status}
                  disabled
                  readOnly
                />
              </div>

              <div className="edit-issue-field">
                <label htmlFor="location_id">
                  Location
                </label>

                <select
                  id="location_id"
                  name="location_id"
                  value={formData.location_id}
                  onChange={handleChange}
                  required
                >
                  <option value="">Select location</option>

                  {locations.map((location) => (
                    <option
                      key={location.location_id}
                      value={location.location_id}
                    >
                      {[
                        location.building_name,
                        location.floor_number
                          ? `Floor ${location.floor_number}`
                          : '',
                        location.room_name,
                      ]
                        .filter(Boolean)
                        .join(' - ')}
                    </option>
                  ))}
                </select>
              </div>

              <div className="edit-issue-field">
                <label htmlFor="facility_name">
                  Facility Name
                </label>

                <input
                  id="facility_name"
                  name="facility_name"
                  type="text"
                  value={formData.facility_name}
                  onChange={handleChange}
                  maxLength={150}
                  required
                />

                <small>
                  {formData.facility_name.length}/150 characters
                </small>
              </div>

              <div className="edit-issue-field">
                <label htmlFor="facility_identifier">
                  Facility Identifier
                </label>

                <small className="field-helper-text">
                  Enter the assigned identification code of the facility or equipment, if available.
                </small>

                <input
                  id="facility_identifier"
                  name="facility_identifier"
                  type="text"
                  value={formData.facility_identifier}
                  onChange={handleChange}
                  placeholder="e.g. FAN-001"
                  maxLength={100}
                />
              </div>

              <div className="edit-issue-field">
                <label htmlFor="specific_area">
                  Specific Area
                </label>

                <small className="field-helper-text">
                  Specify the exact area where the facility issue is located.
                </small>

                <input
                  id="specific_area"
                  name="specific_area"
                  type="text"
                  value={formData.specific_area}
                  onChange={handleChange}
                  placeholder="e.g. Near the instructor table"
                  maxLength={150}
                />
              </div>

              <div className="edit-issue-field">
                <label htmlFor="issue_category">
                  Issue Category
                </label>

                <select
                  id="issue_category"
                  name="issue_category"
                  value={formData.issue_category}
                  onChange={handleChange}
                  required
                >
                  <option value="">Select category</option>
                  <option value="Electrical">Electrical</option>
                  <option value="Furniture">Furniture</option>
                  <option value="Structural">Structural</option>
                  <option value="Other">Other</option>
                </select>
              </div>

              <div className="edit-issue-field">
                <label htmlFor="priority">
                  Priority
                </label>

                <select
                  id="priority"
                  name="priority"
                  value={formData.priority}
                  onChange={handleChange}
                  required
                >
                  <option value="">Select priority</option>

                  {PRIORITY_OPTIONS.map((priority) => (
                    <option key={priority} value={priority}>
                      {priority}
                    </option>
                  ))}
                </select>
              </div>

              <div className="edit-issue-field edit-issue-full">
                <label htmlFor="description">
                  Issue Description *
                </label>

                <textarea
                  id="description"
                  name="description"
                  value={formData.description}
                  onChange={handleChange}
                  placeholder="Describe the facility problem in detail..."
                  maxLength={5000}
                  rows={5}
                  required
                />

                <small>
                  Please provide enough details to help the maintenance team understand the issue.
                </small>

                <small>
                  {formData.description.length}/5000 characters
                </small>
              </div>
            </div>

            <div className="edit-issue-actions">
              <Link
                to={`/facility-issues/${id}`}
                className="edit-issue-cancel"
              >
                Cancel
              </Link>

              <button type="submit" disabled={saving}>
                {saving ? 'Saving...' : 'Save Changes'}
              </button>
            </div>
          </form>
        </section>
      </main>
    </div>
  )
}

export default EditIssue
