# ParSuFix
**Partido State University Facility Fix**

## Project Description

ParSuFix is a web-based campus facility issue management application proposed for Partido State University. It is designed to provide a centralized platform for viewing, reporting, updating, and managing campus facility issues.

The current version focuses on the core CRUD (Create, Read, Update, and Delete) operations for facility issue records, with input validation and database integration.

## GRoup member
Roswell Pancho
Carl jasper Lapitan

## Current Features

- **View Facility Issues** – Display facility issue records retrieved from the database.
- **Search Facility Issues** – Find specific facility issue records.
- **Add Facility Issues** – Submit new facility issue records through a form.
- **Edit Facility Issues** – Update existing facility issue information.
- **Delete Facility Issues** – Remove facility issue records.
- **Input Validation** – Validate user inputs before processing submitted data.
- **Database Integration** – Retrieve and manage records using a PostgreSQL database.

*Note: These features represent the current application's scope. Additional features will be documented as the system continues to be developed.*

## Technology Stack

| Technology | Purpose |
|---|---|
| React | Frontend user interface |
| Vite | Frontend development and build tool |
| Node.js | Backend JavaScript runtime |
| Express.js | REST API development |
| PostgreSQL | Relational database |
| Supabase | Hosted PostgreSQL database |
| pg | PostgreSQL database connection for Express |
| Vercel | Frontend and backend deployment |

## System Architecture

ParSuFix follows a client-server architecture:

```text
React + Vite (Frontend)
         |
         | HTTP Requests
         v
Node.js + Express (Backend API)
         |
         | PostgreSQL Connection (pg)
         v
Supabase PostgreSQL (Database)
```

The React frontend communicates with the Express backend through HTTP requests. The Express API handles application requests and database operations, while Supabase hosts the PostgreSQL database.

## Project Members

- Roswell Pancho
- Carl Jasper Lapitan

## Deployment

- **Frontend:** https://parsu-fix.vercel.app
- **Backend API:** https://parsu-fix-api.vercel.app
- **Database:** Supabase PostgreSQL

## Local Development Setup

### Prerequisites

- Node.js and npm
- Git
- A Supabase PostgreSQL database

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

Create a `.env` file inside the `server` folder:

```env
DATABASE_URL=your_supabase_transaction_pooler_connection_string
```

Start the backend:

```bash
npm start
```

The API runs locally at:

```text
http://localhost:10000
```

### 3. Set Up the Frontend

Open another terminal:

```bash
cd client
npm install
```

Create a `.env` file inside the `client` folder:

```env
VITE_API_URL=http://localhost:10000
```

Start the frontend:

```bash
npm run dev
```

The frontend runs locally at:

```text
http://localhost:5173
```

## Environment Variables

The application uses environment variables to configure the connection between the frontend, backend, and database.

| Variable | Location | Description |
|---|---|---|
| `DATABASE_URL` | Backend | Supabase PostgreSQL connection string |
| `VITE_API_URL` | Frontend | URL of the Express API |

**Security:** Never commit `.env` files, database passwords, or secret credentials to the GitHub repository.

## Development Status

ParSuFix is currently in development. The current deployed version focuses on the core facility issue CRUD functionality. Additional modules and features for the proposed full facility management system may be added in future updates.