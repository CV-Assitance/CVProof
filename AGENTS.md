# AGENTS.md — CVProof

Authoritative repository guide and workspace rules for AI coding agents working on **CVProof** (SWP391 Capstone Project).

## Project Overview
CVProof is an AI-assisted career and recruitment web platform supporting three primary roles (`Candidate`, `Recruiter`, `Admin`):
- **Candidate**: CV builder & multi-version management, PDF/DOCX CV upload, AI inline feedback & 0–100 scoring, GitHub OAuth & repository-to-CV summarization, personalized skill roadmaps, AI mock interviews, and AI-assisted job discovery/recommendations.
- **Recruiter**: Company profile management, job posting CRUD, application tracking, and AI-ranked candidate search.
- **Admin**: User management, standardized skill catalog, learning resource management, and platform analytics dashboard.

## Tech Stack
- **Frontend (`fe/`)**: Vue 3 + Vite
- **Backend (`be/`)**: Java 17 + Spring Boot (REST API)
- **AI Service (`ai/`)**: Python + Google Gemini API (standalone service, prompt templates, and model evaluation scripts)
- **Database (`database/`)**: MariaDB 11.4 / MySQL (`database/cvproof.sql`)

## Repository Structure
- `fe/` — Vue 3 + Vite frontend application
- `be/` — Java 17 + Spring Boot REST API backend
- `ai/` — Standalone Python AI service (Gemini integration, prompts, evaluation benchmarks)
- `database/` — Canonical SQL schema (`cvproof.sql`) and seed scripts
- `docs/` — Repository-side technical documentation:
  - `docs/DRIVE_LINKS.md` — Index of external Google Drive project documents
  - `docs/database/` — Exported ERD diagrams and database notes
  - `docs/api/` — API contracts and Postman/OpenAPI specs
- `docker-compose.yml` — Local MariaDB 11.4 container auto-initialized with `database/cvproof.sql`
- `.env.example` — Environment variable template for local setup

## External Google Drive Resources (Single Source of Truth)
Project management artifacts, SWP391 deliverables, meeting minutes, and the editable ERD diagram are maintained on **Google Drive**.
- Read from Google Drive whenever verifying current requirements, task assignments, or ERD updates.
- Do **not** copy or commit `.docx` / `.xlsx` deliverables into Git.
- Do **not** modify, move, rename, or share any Google Drive file unless explicitly requested by the user.

| Resource | Type | Google Drive ID | URL |
| --- | --- | --- | --- |
| Project Docs Folder (`Bo_mau_tai_lieu_do_an`) | Folder | `1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc` | https://drive.google.com/drive/folders/1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc |
| Project Tracking (`1_Project_Tracking.xlsx`) | Spreadsheet | `11JiX1EK8WBgUc5kNzhGVfzXs7fALmEjg` | https://drive.google.com/file/d/11JiX1EK8WBgUc5kNzhGVfzXs7fALmEjg/view |
| Requirements Spec (`2_RDS_Document.docx`) | Document | `11-KTceBilTS-9sQhLmTpkl6vQv-lfB_l` | https://drive.google.com/file/d/11-KTceBilTS-9sQhLmTpkl6vQv-lfB_l/view |
| System Design Spec (`3_SDS_Document.docx`) | Document | `1bS2gBjfRddrW0QLfAcnKoJpq14whAD52` | https://drive.google.com/file/d/1bS2gBjfRddrW0QLfAcnKoJpq14whAD52/view |
| Meeting Minutes (`Bien_ban_hop/`) | Folder | `10NlLNmCsunvQ3CbFq-sRv4HNp0VMeXh9` | https://drive.google.com/drive/folders/10NlLNmCsunvQ3CbFq-sRv4HNp0VMeXh9 |
| Database ERD (`CVProof.drawio`) | Draw.io Diagram | `1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz` | https://drive.google.com/file/d/1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz/view?usp=drivesdk |

See `docs/DRIVE_LINKS.md` for the complete document index.

## Development & Workflow Rules
- **Database Sync**: Keep `database/cvproof.sql` aligned with `CVProof.drawio`. Whenever schema changes are finalized, update `database/cvproof.sql` and verify compatibility with `docker-compose.yml` (`mariadb:11.4`, `utf8mb4_general_ci`).
- **Service Boundaries**: Keep frontend (`fe/`), core business/REST API (`be/`), and Gemini AI logic (`ai/`) decoupled. Communicate between `be/` and `ai/` via explicit HTTP/JSON contracts documented in `docs/api/`.
- **Branching**: Never push directly to `main`. Use topic branches (`feat/<scope>`, `fix/<scope>`, `docs/<scope>`, `chore/<scope>`).
- **Environment Config**: Update `.env.example` whenever a new required environment variable is added to `fe/`, `be/`, or `ai/`.

## Security & Secret Hygiene
- Never commit `.env`, `.env.*` (except `.env.example`), `application-local.*`, `application-secret.*`, Gemini API keys, GitHub OAuth credentials, JWT secrets, SMTP passwords, or database credentials.
- Never hardcode secrets or personal credentials in source code, prompts, tests, or documentation.
