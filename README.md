# HiFriendz AI Apartment Finder

Phase 1 foundation for an image-based serviced-apartment finder. The project is split into a React/Vite frontend, an Express API, a Flask AI service, and MySQL. This phase intentionally does not implement image embeddings, retrieval, OCR, RAG, Ollama integration, or data collection.

## Project layout

```text
.
├── ai-service/            # Flask service; phase 1 health endpoint only
├── backend/               # Express API; phase 1 health endpoint only
├── database/
│   └── schema.sql         # MySQL schema
├── docs/
│   └── architecture.md    # Component boundaries and phase scope
├── frontend/              # React + Vite health-check page
├── docker-compose.yml     # MySQL for local development
└── .env.example           # MySQL Compose settings
```

## Requirements

- Node.js 20 or newer and npm
- Python 3.10 or newer and pip
- Docker Desktop with Docker Compose (for local MySQL)

## Configure and start MySQL

From the project root in PowerShell:

```powershell
Copy-Item .env.example .env
docker compose up -d mysql
docker compose ps
```

The schema is mounted as a MySQL initialization script and is applied when the database volume is first created. To apply a changed schema to an existing local database, run the SQL manually; initialization scripts are not rerun for an existing volume. Do not use the example credentials outside local development.

## Start the backend

In a new terminal at the project root:

```powershell
Copy-Item backend\.env.example backend\.env
Set-Location backend
npm.cmd install
npm.cmd run dev
```

Verify in another terminal:

```powershell
Invoke-RestMethod http://localhost:3000/api/health
```

Expected response includes `"status": "ok"` and the backend service name.

## Start the AI service

In a new terminal at the project root:

```powershell
Copy-Item ai-service\.env.example ai-service\.env
Set-Location ai-service
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python app.py
```

If PowerShell blocks activation, use the venv interpreter directly:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe app.py
```

Verify with:

```powershell
Invoke-RestMethod http://localhost:5001/health
```

## Start the frontend

In a new terminal at the project root:

```powershell
Copy-Item frontend\.env.example frontend\.env
Set-Location frontend
npm.cmd install
npm.cmd run dev
```

Open the Vite URL printed in the terminal (normally `http://localhost:5173`). The page checks the Express endpoint; the browser does not connect directly to the AI service, MySQL, ChromaDB, or Ollama.

## Health endpoints

| Component | URL | Scope |
|---|---|---|
| Frontend | `http://localhost:5173` | Health-check UI |
| Backend | `http://localhost:3000/api/health` | Express process |
| AI service | `http://localhost:5001/health` | Flask process |
| MySQL | `localhost:3306` | Docker container health status |

The health endpoints are intentionally public and disclose only service status. No business/data API is implemented yet; authenticate and authorize those routes before adding them in a later phase. Backend-to-MySQL connectivity and AI-service orchestration are also intentionally out of scope for this foundation.

## Stop local services

```powershell
docker compose down
```

This keeps the MySQL data volume. To remove the local database and its data, explicitly run `docker compose down -v`.

