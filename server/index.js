
import 'dotenv/config'
import express from 'express'
import cors from 'cors'
import { pool } from './db.js'
import facilityIssuesRouter from './routes/facilityIssues.js'

const app = express()

function logErrorSummary(context, error) {
  console.error(context, {
    name: error.name,
    code: error.code,
  })
}

// Allowed frontend origins
const allowedOrigins = [
  'https://parsu-fix.vercel.app',
  'http://localhost:5173',
]

// CORS configuration
app.use(cors({
  origin: (origin, callback) => {
    if (!origin || allowedOrigins.includes(origin)) {
      return callback(null, true)
    }

    return callback(new Error('Origin not allowed by CORS'))
  },
}))

app.use(express.json())

// Health check
app.get('/api/health', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT NOW() AS server_time, current_database() AS database_name'
    )

    res.status(200).json({
      status: 'ok',
      message: 'ParSuFix API and database are connected.',
      database: result.rows[0].database_name,
      serverTime: result.rows[0].server_time,
    })
  } catch (error) {
    logErrorSummary('Database health check failed:', error)

    res.status(500).json({
      status: 'error',
      message: 'Database connection failed.',
    })
  }
})

// Supporting lookup: active reporters
app.get('/api/users', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT user_id, full_name, role
       FROM public.users
       WHERE role IN (
         'Student',
         'Teaching Personnel',
         'Campus Support Personnel'
       )
       AND account_status = 'Active'
       ORDER BY full_name ASC`
    )

    res.status(200).json(result.rows)
  } catch (error) {
    logErrorSummary('Load reporters error:', error)

    res.status(500).json({
      error: 'Unable to load reporters.',
    })
  }
})

// Supporting lookup: campus locations
app.get('/api/locations', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT location_id, building_name, floor_number, room_name
       FROM public.locations
       ORDER BY building_name, floor_number, room_name`
    )

    res.status(200).json(result.rows)
  } catch (error) {
    logErrorSummary('Load locations error:', error)

    res.status(500).json({
      error: 'Unable to load campus locations.',
    })
  }
})

// Main facility issue CRUD routes
app.use('/api/facility-issues', facilityIssuesRouter)

// Unknown API endpoint
app.use('/api', (req, res) => {
  res.status(404).json({
    error: 'API endpoint not found.',
  })
})

app.use((error, req, res, next) => {
  if (res.headersSent) {
    return next(error)
  }

  const status = Number.isInteger(error.status) &&
    error.status >= 400 &&
    error.status < 500
    ? error.status
    : 500

  if (status >= 500) {
    logErrorSummary('Unhandled API error:', error)
  }

  return res.status(status).json({
    error: status < 500 ? 'Invalid request.' : 'Internal server error.',
  })
})

const PORT = process.env.PORT || 3000

app.listen(PORT, () => {
  console.log(`ParSuFix API running at http://localhost:${PORT}`)
})
