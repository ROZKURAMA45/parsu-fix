
export const ISSUE_CATEGORIES = [
  'Electrical',
  'Furniture',
  'Structural',
  'Other',
]

export const ISSUE_PRIORITIES = [
  'Low',
  'Medium',
  'High',
]

export const ISSUE_STATUSES = [
  'Pending',
  'Pending Review',
  'Assigned',
  'Awaiting Acceptance',
  'Accepted',
  'Declined',
  'In Progress',
  'Rework',
  'Awaiting Admin Verification',
  'Completed',
  'Cancelled',
  'Duplicate',
]

export function isValidId(value) {
  const id = Number(value)

  return (
    value !== null &&
    value !== undefined &&
    String(value).trim() !== '' &&
    Number.isSafeInteger(id) &&
    id > 0
  )
}

export function validateFacilityIssue(body, isCreate = false) {
  const errors = []

  if (!body || typeof body !== 'object' || Array.isArray(body)) {
    return {
      errors: ['Invalid request body.'],
      values: null,
    }
  }

  const reported_by = isValidId(body.reported_by)
    ? Number(body.reported_by)
    : null

  const location_id = isValidId(body.location_id)
    ? Number(body.location_id)
    : null

  const facility_name = String(body.facility_name ?? '').trim()
  const facility_identifier = String(body.facility_identifier ?? '').trim()
  const specific_area = String(body.specific_area ?? '').trim()
  const issue_category = String(body.issue_category ?? '').trim()
  const description = String(body.description ?? '').trim()
  const priority = String(body.priority ?? '').trim()

  const status = isCreate
    ? 'Pending Review'
    : String(body.status ?? '').trim()

  if (!reported_by) {
    errors.push('Please select a valid reporter.')
  }

  if (!location_id) {
    errors.push('Please select a valid location.')
  }

  if (!facility_name) {
    errors.push('Facility name is required.')
  } else if (facility_name.length > 150) {
    errors.push('Facility name must not exceed 150 characters.')
  }

  if (facility_identifier.length > 100) {
    errors.push('Facility identifier must not exceed 100 characters.')
  }

  if (specific_area.length > 150) {
    errors.push('Specific area must not exceed 150 characters.')
  }

  if (!ISSUE_CATEGORIES.includes(issue_category)) {
    errors.push('Please select a valid issue category.')
  }

  if (description.length > 5000) {
    errors.push('Description must not exceed 5000 characters.')
  }

  if (!ISSUE_PRIORITIES.includes(priority)) {
    errors.push('Please select a valid priority.')
  }

  if (!ISSUE_STATUSES.includes(status)) {
    errors.push('Please select a valid status.')
  }

  if (errors.length > 0) {
    return {
      errors,
      values: null,
    }
  }

  return {
    errors: [],
    values: {
      reported_by,
      location_id,
      facility_name,
      facility_identifier: facility_identifier || null,
      specific_area: specific_area || null,
      issue_category,
      description,
      priority,
      status,
    },
  }
}
