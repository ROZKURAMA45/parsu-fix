
const API_BASE_URL = (
  import.meta.env.VITE_API_URL || 'http://localhost:3000'
).replace(/\/$/, '')

// Centralized API request handler
async function apiRequest(path, options = {}) {
  const response = await fetch(`${API_BASE_URL}${path}`, {
    ...options,
    headers: {
      ...(options.body ? { 'Content-Type': 'application/json' } : {}),
      ...options.headers,
    },
  })

  if (response.status === 204) {
    return null
  }

  const data = await response.json().catch(() => ({}))

  if (!response.ok) {
    const error = new Error(
      data.error || 'Something went wrong with the request.'
    )

    error.status = response.status
    error.details = data.errors || []

    throw error
  }

  return data
}

// GET: List, search, and filter facility issues
export function getFacilityIssues(filters = {}) {
  const params = new URLSearchParams()

  if (filters.q) params.set('q', filters.q)
  if (filters.status) params.set('status', filters.status)
  if (filters.priority) params.set('priority', filters.priority)

  const query = params.toString()

  return apiRequest(
    `/api/facility-issues${query ? `?${query}` : ''}`
  )
}

// GET: View one facility issue
export function getFacilityIssue(id) {
  return apiRequest(`/api/facility-issues/${id}`)
}

// POST: Create facility issue
export function createFacilityIssue(issue) {
  return apiRequest('/api/facility-issues', {
    method: 'POST',
    body: JSON.stringify(issue),
  })
}

// PUT: Update facility issue
export function updateFacilityIssue(id, issue) {
  return apiRequest(`/api/facility-issues/${id}`, {
    method: 'PUT',
    body: JSON.stringify(issue),
  })
}

// DELETE: Delete facility issue
export function deleteFacilityIssue(id) {
  return apiRequest(`/api/facility-issues/${id}`, {
    method: 'DELETE',
  })
}

// GET: Active reporting users
export function getReporters() {
  return apiRequest('/api/users')
}

// GET: Campus locations
export function getLocations() {
  return apiRequest('/api/locations')
}
