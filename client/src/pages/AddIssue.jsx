
import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import FacilityHeader from '../components/FacilityHeader'
import {
  getReporters,
  getLocations,
  createFacilityIssue,
} from '../api'
import './FacilityIssues.css'
import './AddIssue.css'

const initialForm = {
  reported_by: '',
  location_id: '',
  facility_name: '',
  facility_identifier: '',
  specific_area: '',
  issue_category: '',
  description: '',
  priority: 'Medium',
}

function AddIssue() {
  const navigate = useNavigate()

  const [form, setForm] = useState(initialForm)
  const [reporters, setReporters] = useState([])
  const [locations, setLocations] = useState([])

  const [loading, setLoading] = useState(true)
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState('')
  const [success, setSuccess] = useState(null)

  useEffect(() => {
    let ignore = false

    async function loadFormOptions() {
      try {
        setLoading(true)
        setError('')

        const [reporterData, locationData] = await Promise.all([
          getReporters(),
          getLocations(),
        ])

        if (!ignore) {
          setReporters(reporterData)
          setLocations(locationData)
        }
      } catch (err) {
        if (!ignore) {
          setError(err.message || 'Unable to load form options.')
        }
      } finally {
        if (!ignore) {
          setLoading(false)
        }
      }
    }

    loadFormOptions()

    return () => {
      ignore = true
    }
  }, [])

  function showValidationError(message) {
    setError(message)

    setTimeout(() => {
      document.querySelector('.add-issue-error')?.scrollIntoView({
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

    setForm((previous) => ({
      ...previous,
      [name]: limitedValue,
    }))

    setError('')
    setSuccess(null)
  }

  async function handleSubmit(event) {
    event.preventDefault()

    if (saving) return

    setError('')
    setSuccess(null)

    const facilityName = form.facility_name
      .trim()
      .split(/\s+/)
      .map((word) => (
        word
          ? word.charAt(0).toUpperCase() + word.slice(1).toLowerCase()
          : ''
      ))
      .join(' ')
    const description = form.description.trim()
    const facilityIdentifier = form.facility_identifier.trim()
    const specificArea = form.specific_area.trim()

    if (!form.reported_by || !form.location_id) {
      showValidationError('Please select a reporter and campus location.')
      return
    }

    if (!facilityName) {
      showValidationError('Please enter the facility name.')
      return
    }

    if (!form.issue_category) {
      showValidationError('Please select an issue category.')
      return
    }

    if (!description) {
      showValidationError('Please provide a description of the facility issue.')
      return
    }

    if (!form.priority) {
      showValidationError('Please select a priority.')
      return
    }

    if (facilityName.length > 150) {
      showValidationError('Facility name must not exceed 150 characters.')
      return
    }

    if (facilityIdentifier.length > 100) {
      showValidationError('Facility identifier must not exceed 100 characters.')
      return
    }

    if (specificArea.length > 150) {
      showValidationError('Specific area must not exceed 150 characters.')
      return
    }

    if (description.length > 5000) {
      showValidationError('Description must not exceed 5000 characters.')
      return
    }

    setSaving(true)

    try {
      const payload = {
        ...form,
        reported_by: Number(form.reported_by),
        location_id: Number(form.location_id),
        facility_name: facilityName,
        facility_identifier: facilityIdentifier || null,
        specific_area: specificArea || null,
        description,
        status: 'Pending Review',
      }

      const createdIssue = await createFacilityIssue(payload)

      setSuccess(createdIssue)
      setForm(initialForm)
    } catch (err) {
      const validationMessages = err.details?.length
        ? err.details.join(' ')
        : ''

      showValidationError(
        validationMessages ||
        err.message ||
        'Unable to create the facility issue.'
      )
    } finally {
      setSaving(false)
    }
  }

  return (
    <div className="facility-page">
      <FacilityHeader />

      <main className="facility-main">
        <section className="facility-card add-issue-card">

          <Link to="/facility-issues" className="back-to-issues">
            ← Back to Facility Issues
          </Link>

          <div className="facility-page-heading">
            <div>
              <p className="facility-eyebrow">
                PARTIDO STATE UNIVERSITY
              </p>

              <h1>Add Facility Issue</h1>

              <p className="facility-subtitle">
                Provide the details of the campus facility issue.
              </p>
            </div>
          </div>

          {loading && (
            <div className="facility-message">
              Loading reporters and campus locations...
            </div>
          )}

          {!loading && success && (
            <div className="add-issue-success" role="status">
              <h3>Facility issue created successfully!</h3>

              <p>
                Your new report has been saved with Issue ID #
                {success.issue_id}.
              </p>

              <div className="add-success-actions">
                <button
                  type="button"
                  onClick={() => navigate(`/facility-issues/${success.issue_id}`)}
                >
                  View Issue Details
                </button>

                <button
                  type="button"
                  className="secondary-success-button"
                  onClick={() => {
                    setSuccess(null)
                    setError('')
                  }}
                >
                  Add Another Issue
                </button>
              </div>
            </div>
          )}

          {!loading && !success && (
            <>
              {error && (
                <div className="add-issue-error" role="alert">
                  {error}
                </div>
              )}

              {reporters.length === 0 || locations.length === 0 ? (
                <div className="facility-message" role="alert">
                  {reporters.length === 0
                    ? 'No reporters are currently available.'
                    : 'No campus locations are currently available.'}
                </div>
              ) : (
                <form
                  onSubmit={handleSubmit}
                  className="add-issue-form"
                  noValidate
                >

                  <div className="add-form-section">
                    <h2>Reporter and Location</h2>

                    <div className="add-form-grid">

                      <label className="add-form-field">
                        <span>Reported By <b>*</b></span>

                        <select
                          name="reported_by"
                          value={form.reported_by}
                          onChange={handleChange}
                          required
                        >
                          <option value="">Select reporter</option>

                          {reporters.map((reporter) => (
                            <option
                              key={reporter.user_id}
                              value={reporter.user_id}
                            >
                              {reporter.full_name} ({reporter.role})
                            </option>
                          ))}
                        </select>
                      </label>

                      <label className="add-form-field">
                        <span>Campus Location <b>*</b></span>

                        <select
                          name="location_id"
                          value={form.location_id}
                          onChange={handleChange}
                          required
                        >
                          <option value="">Select campus location</option>

                          {locations.map((location) => (
                            <option
                              key={location.location_id}
                              value={location.location_id}
                            >
                              {location.building_name} - {location.floor_number} - {location.room_name}
                            </option>
                          ))}
                        </select>
                      </label>

                    </div>
                  </div>

                  <div className="add-form-section">
                    <h2>Facility Information</h2>

                    <div className="add-form-grid">

                      <label className="add-form-field">
                        <span>Facility Name <b>*</b></span>

                        <input
                          type="text"
                          name="facility_name"
                          value={form.facility_name}
                          onChange={handleChange}
                          placeholder="e.g. Electric Fan"
                          maxLength={150}
                          required
                        />

                        <small>
                          {form.facility_name.length}/150 characters
                        </small>
                      </label>

                      <label className="add-form-field">
                        <span>Facility Identifier</span>

                        <small className="field-helper-text">
                          Enter the assigned identification code of the facility or equipment, if available.
                        </small>

                        <input
                          type="text"
                          name="facility_identifier"
                          value={form.facility_identifier}
                          onChange={handleChange}
                          placeholder="e.g. FAN-001"
                          maxLength={100}
                        />
                      </label>

                      <label className="add-form-field">
                        <span>Specific Area</span>

                        <small className="field-helper-text">
                          Specify the exact area where the facility issue is located.
                        </small>

                        <input
                          type="text"
                          name="specific_area"
                          value={form.specific_area}
                          onChange={handleChange}
                          placeholder="e.g. Near the instructor table"
                          maxLength={150}
                        />
                      </label>

                      <label className="add-form-field">
                        <span>Issue Category <b>*</b></span>

                        <select
                          name="issue_category"
                          value={form.issue_category}
                          onChange={handleChange}
                          required
                        >
                          <option value="">Select category</option>
                          <option value="Electrical">Electrical</option>
                          <option value="Furniture">Furniture</option>
                          <option value="Structural">Structural</option>
                          <option value="Other">Other</option>
                        </select>
                      </label>

                      <label className="add-form-field">
                        <span>Priority <b>*</b></span>

                        <select
                          name="priority"
                          value={form.priority}
                          onChange={handleChange}
                          required
                        >
                          <option value="Low">Low</option>
                          <option value="Medium">Medium</option>
                          <option value="High">High</option>
                        </select>
                      </label>

                    </div>
                  </div>

                  <div className="add-form-section">
                    <h2>Issue Description</h2>

                    <label className="add-form-field">
                      <span>Issue Description <b>*</b></span>

                      <textarea
                        name="description"
                        value={form.description}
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
                        {form.description.length}/5000 characters
                      </small>
                    </label>
                  </div>

                  <div className="add-issue-actions">
                    <Link
                      to="/facility-issues"
                      className="cancel-issue-button"
                    >
                      Cancel
                    </Link>

                    <button
                      type="submit"
                      className="submit-issue-button"
                      disabled={saving || loading}
                    >
                      {saving ? 'Saving Issue...' : 'Submit Facility Issue'}
                    </button>
                  </div>

                  <p className="add-form-note">
                    Fields marked with * are required.
                  </p>

                </form>
              )}
            </>
          )}

        </section>
      </main>
    </div>
  )
}

export default AddIssue
