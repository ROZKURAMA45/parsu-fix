# ParSuFix
**Partido State University Facility Fix**

## Project Description

ParSuFix is a web-based campus facility issue management application for Partido State University. It provides a centralized way to view, report, update, and manage campus facility issues.

The current application focuses on CRUD (Create, Read, Update, and Delete) operations for facility issue records, with input validation and PostgreSQL database integration through an Express API.

## Current Features

- **View Facility Issues** – Display facility issue records retrieved from the database.
- **Search Facility Issues** – Search issues by facility name, facility identifier, description, reporter, or building; filter by status and priority.
- **Add Facility Issues** – Submit new facility issue records through a form.
- **Edit Facility Issues** – Update existing facility issue information.
- **Delete Facility Issues** – Delete an issue when it has no linked assignments or photos. The API rejects deletion when linked records exist.
- **Input Validation** – Validate issue fields and references in the frontend and backend.
- **Database Integration** – Retrieve and manage records using PostgreSQL.

The current application scope is the facility issue CRUD workflow. Other tables in the database schema support broader workflows that are not currently exposed as application features.

## Technology Stack

| Technology | Purpose |
|---|---|
| React | Frontend user interface |
| Vite | Frontend development and build tool |
| Node.js | Backend JavaScript runtime |
| Express.js | REST API |
| PostgreSQL | Relational database |
| Supabase | Hosted PostgreSQL database |
| `pg` | PostgreSQL connection from the Express backend |
| Vercel | Frontend and backend deployment |

## System Architecture

```text
React + Vite (Frontend)
        |
        | HTTP requests (fetch)
        v
Node.js + Express (Backend API)
        |
        | PostgreSQL connection (pg)
        v
Supabase PostgreSQL (Database)
```

The React frontend communicates with the Express API over HTTP. The Express backend handles API requests and database operations. The frontend does not connect directly to Supabase using `supabase-js`.

## Project Members and Roles

| Team Member | Assigned Role | Responsibilities |
|---|---|---|
| Roswell Pancho | UI/UX Designer, Frontend Developer, and Backend Developer | Designs the user interface and user experience, develops the React frontend, implements the Express backend and API endpoints, and integrates the PostgreSQL database. |
| Carl Jasper Lapitan | Tester and Bug Identification | Tests application functionality, identifies bugs and errors, checks system behavior, and reports issues for correction. |

## Deployment

- **Frontend:** https://parsu-fix.vercel.app
- **Backend API:** https://parsu-fix-api.vercel.app
- **Database:** Supabase PostgreSQL

## Local Development Setup

### Prerequisites

- Node.js and npm
- Git
- A PostgreSQL database accessible through a connection string

### 1. Clone the Repository

```bash
git clone https://github.com/ROZKURAMA45/parsu-fix.git
cd parsu-fix
```

### 2. Set Up the Backend

```bash
cd server
npm install
```

Create `server/.env` using the variables shown in `server/.env.example`:

```env
DATABASE_URL=your_postgresql_connection_string
PORT=3000
```

`DATABASE_URL` is required. `PORT` is optional; the server defaults to port `3000`.

Start the backend:

```bash
npm start
```

The API runs locally at `http://localhost:3000` by default.

### 3. Set Up the Frontend

Open another terminal at the repository root, then run:

```bash
cd client
npm install
```

The frontend defaults to the local API at `http://localhost:3000`. To use a different API URL, create `client/.env`:

```env
VITE_API_URL=http://localhost:3000
```

Start the frontend:

```bash
npm run dev
```

The frontend runs locally at `http://localhost:5173`.

## Environment Variables

| Variable | Used by / location | Required? | Behavior |
|---|---|---|---|
| `DATABASE_URL` | Backend; listed in `server/.env.example` | Yes | PostgreSQL connection string used by `pg`. The backend reports an error on startup if it is missing. |
| `PORT` | Backend; listed in `server/.env.example` | No | Port for the Express server. Defaults to `3000` when unset. |
| `VITE_API_URL` | Frontend | No | Base URL for the Express API. Defaults to `http://localhost:3000` when unset. Set it to the deployed API URL for a deployed frontend build. |
| `CLIENT_URL` | Listed in `server/.env.example` | No | Present in the example file but not currently read by the application. CORS origins are configured directly in the server source. |

The repository includes `server/.env.example`. The current project does not include a `client/.env.example`; create `client/.env` locally when a custom API URL is needed. Never commit `.env` files, database passwords, or other secret credentials.

## API Routes

All routes below are served by the Express API. The issue routes are mounted at `/api/facility-issues`.

| Method | Route | Purpose |
|---|---|---|
| `GET` | `/api/health` | Checks API/database connectivity and returns health information. |
| `GET` | `/api/users` | Returns active users in the permitted reporter roles for the issue form. |
| `GET` | `/api/locations` | Returns campus locations for the issue form. |
| `GET` | `/api/facility-issues` | Lists facility issues. Optional query parameters: `q` searches facility name, facility identifier, description, reporter name, and building name; `status` and `priority` filter results. |
| `GET` | `/api/facility-issues/:id` | Retrieves one facility issue by ID. |
| `POST` | `/api/facility-issues` | Creates a facility issue after validating the submitted fields and reporter/location references. |
| `PUT` | `/api/facility-issues/:id` | Updates facility issue details after validating the ID, fields, and reporter/location references. |
| `DELETE` | `/api/facility-issues/:id` | Deletes a facility issue if it has no linked assignments or photos; otherwise returns a conflict response. |

Unmatched paths under `/api` return a JSON 404 response.

## PostgreSQL Database Schema

The PostgreSQL schema in `database/supabase_schema.sql` defines ten application/business tables. The lists below show each column's PostgreSQL type and important nullability, default, key, and relationship rules from that schema. Unless marked otherwise, a column with no `NOT NULL` or default is nullable and has no default.

### `facility_issues` — Main CRUD Table

| Column | Type | Rules |
|---|---|---|
| `issue_id` | `INTEGER` | Identity primary key; nonnegative check. |
| `reported_by` | `INTEGER` | Required; nonnegative check; foreign key to `users.user_id`. |
| `location_id` | `INTEGER` | Required; nonnegative check; foreign key to `locations.location_id`. |
| `facility_name` | `VARCHAR(150)` | Required. |
| `facility_identifier` | `VARCHAR(100)` | Optional. |
| `specific_area` | `VARCHAR(150)` | Optional. |
| `issue_category` | `VARCHAR(50)` | Required. |
| `description` | `TEXT` | Required. |
| `priority` | `VARCHAR(20)` | Required; defaults to `Medium`. |
| `status` | `VARCHAR(30)` | Required; defaults to `Pending Review`. |
| `reported_at` | `TIMESTAMP WITHOUT TIME ZONE` | Required; defaults to the current timestamp. |
| `updated_at` | `TIMESTAMP WITHOUT TIME ZONE` | Required; defaults to the current timestamp. |
| `resolved_at` | `TIMESTAMP WITHOUT TIME ZONE` | Optional. |
| `reviewed_by` | `INTEGER` | Optional; nonnegative when set; foreign key to `users.user_id`; set to `NULL` if the referenced user is deleted. |
| `reviewed_at` | `TIMESTAMP WITHOUT TIME ZONE` | Optional. |
| `admin_feedback` | `TEXT` | Optional. |
| `duplicate_of_issue_id` | `INTEGER` | Optional; nonnegative when set; self-referencing foreign key to `facility_issues.issue_id`; set to `NULL` if the referenced issue is deleted. |

### Supporting and Workflow Tables

| Table | Columns, Types, and Rules |
|---|---|
| `users` | `user_id INTEGER` identity primary key and nonnegative; `full_name VARCHAR(150) NOT NULL`; `email VARCHAR(150) NOT NULL UNIQUE`; `password_hash VARCHAR(255) NOT NULL`; `phone VARCHAR(20)` optional; `role VARCHAR(40) NOT NULL`; `account_status VARCHAR(20) NOT NULL DEFAULT 'Active'`; `created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP`. |
| `locations` | `location_id INTEGER` identity primary key and nonnegative; `building_name VARCHAR(150) NOT NULL`; `floor_number VARCHAR(30)` optional; `room_name VARCHAR(100)` optional. |
| `maintenance_staff` | `staff_id INTEGER` identity primary key and nonnegative; `user_id INTEGER NOT NULL UNIQUE` and nonnegative, foreign key to `users.user_id`; `specialization VARCHAR(100)` optional; `availability_status VARCHAR(30) NOT NULL DEFAULT 'Available'`. |
| `issue_assignments` | `assignment_id INTEGER` identity primary key and nonnegative; `issue_id INTEGER NOT NULL` and nonnegative, foreign key to `facility_issues.issue_id`; `staff_id INTEGER NOT NULL` and nonnegative, foreign key to `maintenance_staff.staff_id`; `assigned_by INTEGER NOT NULL` and nonnegative, foreign key to `users.user_id`; `verified_by INTEGER` optional and nonnegative when set, foreign key to `users.user_id`; `verified_at TIMESTAMP WITHOUT TIME ZONE` optional; `assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP`; `scheduled_date DATE` optional; `scheduled_time TIME WITHOUT TIME ZONE` optional; `assignment_status VARCHAR(30) NOT NULL DEFAULT 'Assigned'`; `responded_at TIMESTAMP WITHOUT TIME ZONE` optional; `assignment_notes TEXT` optional; `response_reason TEXT` optional. |
| `repair_records` | `assignment_id INTEGER NOT NULL` and nonnegative, foreign key to `issue_assignments.assignment_id`; `repair_no INTEGER NOT NULL` and nonnegative; together they form the primary key; `action_taken TEXT NOT NULL`; `repair_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP`; `remarks TEXT` optional. |
| `assignment_reworks` | `rework_id INTEGER` identity primary key and nonnegative; `assignment_id INTEGER NOT NULL` and nonnegative, foreign key to `issue_assignments.assignment_id`; `repair_no INTEGER NOT NULL` and nonnegative; `returned_by INTEGER NOT NULL` and nonnegative, foreign key to `users.user_id`; `reason TEXT NOT NULL`; `returned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL`; `resubmitted_at TIMESTAMP WITHOUT TIME ZONE` optional. |
| `issue_photos` | `issue_photo_id INTEGER` identity primary key and nonnegative; `issue_id INTEGER NOT NULL` and nonnegative, foreign key to `facility_issues.issue_id`; `file_path VARCHAR(500) NOT NULL`; `original_filename VARCHAR(255) NOT NULL`; `mime_type VARCHAR(100) NOT NULL`; `file_size BIGINT NOT NULL` and nonnegative; `uploaded_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP`. |
| `repair_photos` | `repair_photo_id INTEGER` identity primary key and nonnegative; `assignment_id INTEGER NOT NULL` and nonnegative; `repair_no INTEGER NOT NULL` and nonnegative; together they reference `repair_records(assignment_id, repair_no)`; `file_path VARCHAR(500) NOT NULL`; `original_filename VARCHAR(255) NOT NULL`; `mime_type VARCHAR(100) NOT NULL`; `file_size BIGINT NOT NULL` and nonnegative; `uploaded_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP`. |
| `notifications` | `id UUID` primary key with `gen_random_uuid()` default; `notifiable_type VARCHAR(255) NOT NULL`; `notifiable_id BIGINT NOT NULL` and nonnegative; `type VARCHAR(255) NOT NULL`; `data JSONB NOT NULL`; `read_at TIMESTAMP WITHOUT TIME ZONE` optional; `created_at TIMESTAMP WITHOUT TIME ZONE` optional; `updated_at TIMESTAMP WITHOUT TIME ZONE` optional. |

The SQL schema enables row-level security on all ten tables. It is marked structure-only: import database data separately after the schema is created. The React client uses the Express API; database access is performed on the server using `pg`.

## Changes from the Original Database Project

The original `campusfix_db` schema was exported from MySQL/MariaDB. The current schema file, `database/supabase_schema.sql`, converts the application database structure to PostgreSQL for the React + Express application and its Supabase PostgreSQL database.

The `database/schema.sql` and `database/db_project.sql` files are historical MySQL/MariaDB exports and are not the active PostgreSQL schema. Use `database/supabase_schema.sql` for the current PostgreSQL schema.

- The PostgreSQL schema retains the ten application/business tables: `users`, `locations`, `maintenance_staff`, `facility_issues`, `issue_assignments`, `repair_records`, `assignment_reworks`, `issue_photos`, `repair_photos`, and `notifications`.
- It excludes the six Laravel infrastructure tables (`cache`, `cache_locks`, `failed_jobs`, `jobs`, `job_batches`, and `migrations`) because the React + Express application does not use them.
- Auto-incrementing integer identifiers are represented using PostgreSQL identity columns. The schema comments note that `GENERATED BY DEFAULT AS IDENTITY` allows importing existing explicit IDs.
- `notifications.data` uses PostgreSQL `JSONB`.
- The original MySQL `ON UPDATE CURRENT_TIMESTAMP` behavior for `updated_at` is handled in the Express update query.
- The PostgreSQL schema adds nonnegative checks and preserves key relationships and indexes defined for the application.

These changes align the schema with the required PostgreSQL/Supabase database and retain the tables used by the application without carrying over Laravel-only infrastructure. The existing MySQL/MariaDB schema files remain in the `database` folder as the original project schema.

## Screenshots

Add actual screenshots of the running ParSuFix application to `docs/screenshots/` using the filenames below:

- `facility-issues-list.png` — Facility Issues list page, showing the issue records and available search/filter controls.
- `facility-issue-form.png` — Add Facility Issue form.
- `mobile-view.png` — ParSuFix displayed at a mobile viewport.

Once the screenshots are saved in the repository, add the image links below:

### Facility Issues List

![Facility Issues List](docs/screenshots/facility-issues-list.png)

### Facility Issue Form

![Facility Issue Form](docs/screenshots/facility-issue-form.png)

### Mobile View

![Mobile View](docs/screenshots/mobile-view.png)

## Development Status

ParSuFix is currently in development. The deployed application focuses on the facility issue CRUD workflow. Additional modules for the broader facility management system are outside the current application's documented scope.