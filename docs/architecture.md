# Architecture and Phase 1 boundaries

## Components

- **React + Vite (`frontend/`)**: health-check page and, in later phases, the administration and apartment-search UI.
- **Node.js + Express (`backend/`)**: API boundary for the frontend. The frontend must not connect directly to data stores or model services.
- **Python + Flask (`ai-service/`)**: future home for image encoding/retrieval, OCR, RAG, and LLM integration. Phase 1 exposes only a health endpoint.
- **MySQL (`database/schema.sql`)**: relational apartment/project/source/search-history schema.
- **ChromaDB and image storage**: reserved for later phases; not provisioned or connected in Phase 1.

## Data flow target

The intended later search flow is: browser uploads an image to the backend; the backend coordinates the AI service and relational data lookup; the AI service performs model/vector operations; the backend returns verified apartment facts and source references. The browser never accesses ChromaDB or Ollama directly.

## Phase 1 implementation

- Independent frontend, backend, and AI-service applications with local health checks.
- MySQL schema and a local Compose database service.
- No imported listings, sample search results, crawler, credentials, or protected-site access.
- Schema fields that may not be available from a public source remain nullable. `verified_at` records verification time when known; it does not imply a listing is currently available.
- Health endpoints are public and minimal. Add authentication/authorization before exposing future business APIs.

