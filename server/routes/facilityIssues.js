
import { Router } from 'express'
import { pool } from '../db.js'
import {
  isValidId,
  validateFacilityIssue,
  ISSUE_STATUSES,
  ISSUE_PRIORITIES,
} from '../validators/facilityIssue.js'

const router = Router()

const issueSelect = `
  SELECT
    fi.*,
    u.full_name AS reporter_name,
    u.email AS reporter_email,
    l.building_name,
    l.floor_number,
    l.room_name
  FROM facility_issues fi
  LEFT JOIN users u
    ON fi.reported_by = u.user_id
  LEFT JOIN locations l
    ON fi.location_id = l.location_id
`

async function validateReferences(values, existingReporterId = null) {
  const errors = []

  const reporterResult = await pool.query(
    `SELECT user_id, role, account_status
     FROM users
     WHERE user_id = $1`,
    [values.reported_by]
  )

  if (reporterResult.rowCount === 0) {
    errors.push('Selected reporter does not exist.')
  } else {
    const reporter = reporterResult.rows[0]

    const allowedRoles = [
      'Student',
      'Teaching Personnel',
      'Campus Support Personnel',
    ]

    const isExistingReporter =
      existingReporterId !== null &&
      Number(existingReporterId) === Number(reporter.user_id)

    if (
      !isExistingReporter &&
      !allowedRoles.includes(reporter.role)
    ) {
      errors.push('Selected reporter is not allowed to submit issues.')
    }

    if (
      !isExistingReporter &&
      reporter.account_status !== 'Active'
    ) {
      errors.push('Selected reporter account is not active.')
    }
  }

  const locationResult = await pool.query(
    `SELECT location_id
     FROM locations
     WHERE location_id = $1`,
    [values.location_id]
  )

  if (locationResult.rowCount === 0) {
    errors.push('Selected location does not exist.')
  }

  return errors
}

// GET ALL FACILITY ISSUES
router.get('/', async (req, res) => {
  try {
    const { q = '', status = '', priority = '' } = req.query

    const search = String(q).trim()

    if (search.length > 150) {
      return res.status(400).json({
        error: 'Search must not exceed 150 characters.',
      })
    }

    if (status && !ISSUE_STATUSES.includes(status)) {
      return res.status(400).json({
        error: 'Invalid status filter.',
      })
    }

    if (priority && !ISSUE_PRIORITIES.includes(priority)) {
      return res.status(400).json({
        error: 'Invalid priority filter.',
      })
    }

    const conditions = []
    const values = []

    if (search) {
      values.push(`%${search}%`)
      conditions.push(`
        (
          fi.facility_name ILIKE $${values.length}
          OR fi.facility_identifier ILIKE $${values.length}
          OR fi.description ILIKE $${values.length}
          OR u.full_name ILIKE $${values.length}
          OR l.building_name ILIKE $${values.length}
        )
      `)
    }

    if (status) {
      values.push(status)
      conditions.push(`fi.status = $${values.length}`)
    }

    if (priority) {
      values.push(priority)
      conditions.push(`fi.priority = $${values.length}`)
    }

    const whereClause = conditions.length
      ? `WHERE ${conditions.join(' AND ')}`
      : ''

    const result = await pool.query(
      `
        ${issueSelect}
        ${whereClause}
        ORDER BY fi.reported_at DESC, fi.issue_id DESC
      `,
      values
    )

    return res.json(result.rows)
  } catch (error) {
    console.error('GET facility issues error:', error.message)

    return res.status(500).json({
      error: 'Unable to retrieve facility issues.',
    })
  }
})

// GET ONE FACILITY ISSUE
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params

    if (!isValidId(id)) {
      return res.status(400).json({
        error: 'Invalid facility issue ID.',
      })
    }

    const result = await pool.query(
      `${issueSelect}
       WHERE fi.issue_id = $1`,
      [Number(id)]
    )

    if (result.rowCount === 0) {
      return res.status(404).json({
        error: 'Facility issue not found.',
      })
    }

    return res.json(result.rows[0])
  } catch (error) {
    console.error('GET facility issue error:', error.message)

    return res.status(500).json({
      error: 'Unable to retrieve facility issue.',
    })
  }
})

// CREATE FACILITY ISSUE
router.post('/', async (req, res) => {
  try {
    const { errors, values } = validateFacilityIssue(req.body, true)

    if (errors.length > 0) {
      return res.status(400).json({
        error: 'Please check the submitted information.',
        errors,
      })
    }

    const referenceErrors = await validateReferences(values)

    if (referenceErrors.length > 0) {
      return res.status(400).json({
        error: 'Invalid reporter or location.',
        errors: referenceErrors,
      })
    }

    const result = await pool.query(
      `
        INSERT INTO facility_issues (
          reported_by,
          location_id,
          facility_name,
          facility_identifier,
          specific_area,
          issue_category,
          description,
          priority,
          status
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
        RETURNING *
      `,
      [
        values.reported_by,
        values.location_id,
        values.facility_name,
        values.facility_identifier,
        values.specific_area,
        values.issue_category,
        values.description,
        values.priority,
        'Pending Review',
      ]
    )

    return res.status(201).json(result.rows[0])
  } catch (error) {
    console.error('POST facility issue error:', error.message)

    return res.status(500).json({
      error: 'Unable to create facility issue.',
    })
  }
})

// UPDATE FACILITY ISSUE
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params

    if (!isValidId(id)) {
      return res.status(400).json({
        error: 'Invalid facility issue ID.',
      })
    }

    const existingResult = await pool.query(
      `SELECT reported_by, status
       FROM facility_issues
       WHERE issue_id = $1`,
      [Number(id)]
    )

    if (existingResult.rowCount === 0) {
      return res.status(404).json({
        error: 'Facility issue not found.',
      })
    }

    const existing = existingResult.rows[0]

    const { errors, values } = validateFacilityIssue(
      {
        ...req.body,
        status: existing.status,
      },
      false
    )

    if (errors.length > 0) {
      return res.status(400).json({
        error: 'Please check the submitted information.',
        errors,
      })
    }

    const referenceErrors = await validateReferences(
      values,
      existing.reported_by
    )

    if (referenceErrors.length > 0) {
      return res.status(400).json({
        error: 'Invalid reporter or location.',
        errors: referenceErrors,
      })
    }

    const result = await pool.query(
      `
        UPDATE facility_issues
        SET
          reported_by = $1,
          location_id = $2,
          facility_name = $3,
          facility_identifier = $4,
          specific_area = $5,
          issue_category = $6,
          description = $7,
          priority = $8,
          updated_at = NOW()
        WHERE issue_id = $9
        RETURNING *
      `,
      [
        values.reported_by,
        values.location_id,
        values.facility_name,
        values.facility_identifier,
        values.specific_area,
        values.issue_category,
        values.description,
        values.priority,
        Number(id),
      ]
    )

    if (result.rowCount === 0) {
      return res.status(404).json({
        error: 'Facility issue not found.',
      })
    }

    return res.json(result.rows[0])
  } catch (error) {
    console.error('PUT facility issue error:', error.message)

    return res.status(500).json({
      error: 'Unable to update facility issue.',
    })
  }
})

// DELETE FACILITY ISSUE
router.delete('/:id', async (req, res) => {
  if (!isValidId(req.params.id)) {
    return res.status(400).json({
      error: 'Invalid facility issue ID.',
    })
  }

  let client

  try {
    client = await pool.connect()

    await client.query('BEGIN')

    const issueResult = await client.query(
      `SELECT issue_id
       FROM facility_issues
       WHERE issue_id = $1
       FOR UPDATE`,
      [Number(req.params.id)]
    )

    if (issueResult.rowCount === 0) {
      await client.query('ROLLBACK')

      return res.status(404).json({
        error: 'Facility issue not found.',
      })
    }

    const dependencyResult = await client.query(
      `
        SELECT
          EXISTS (
            SELECT 1
            FROM issue_assignments
            WHERE issue_id = $1
          ) AS has_assignments,
          EXISTS (
            SELECT 1
            FROM issue_photos
            WHERE issue_id = $1
          ) AS has_photos
      `,
      [Number(req.params.id)]
    )

    const { has_assignments, has_photos } =
      dependencyResult.rows[0]

    if (has_assignments || has_photos) {
      await client.query('ROLLBACK')

      return res.status(409).json({
        error: 'This issue cannot be deleted because it has linked records.',
      })
    }

    await client.query(
      `DELETE FROM facility_issues
       WHERE issue_id = $1`,
      [Number(req.params.id)]
    )

    await client.query('COMMIT')

    return res.status(204).send()
  } catch (error) {
    if (client) {
      await client.query('ROLLBACK').catch(() => {})
    }

    console.error('DELETE facility issue error:', error.message)

    return res.status(500).json({
      error: 'Unable to delete facility issue.',
    })
  } finally {
    client?.release()
  }
})

export default router
