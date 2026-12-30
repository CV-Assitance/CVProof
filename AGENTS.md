# AGENTS.md — CVProof Project Context

This file provides repository context and external Google Drive references for AI coding agents working on **CVProof** (SWP391 Capstone Project).

## Tech Stack
- **Frontend (`fe/`)**: Vue 3 + Vite
- **Backend (`be/`)**: Java 17 + Spring Boot (REST API)
- **AI Service (`ai/`)**: Python + Google Gemini API (CV review/scoring, inline feedback, GitHub project summarization, mock interview, roadmap & job/candidate matching)
- **Database (`database/`)**: MySQL / MariaDB (`database/cvproof.sql`)

## Repository Layout
- `fe/` — Vue 3 + Vite web application
- `be/` — Java 17 + Spring Boot REST API server
- `ai/` — Standalone Python AI service, prompt templates, and model evaluation scripts
- `database/` — Canonical SQL schema (`cvproof.sql`) and seed scripts
- `docs/` — Technical documentation (`docs/DRIVE_LINKS.md`, `docs/database/`, `docs/api/`)

## External Google Drive Resources (Single Source of Truth for Docs)
Project management docs, SWP391 templates, meeting minutes, and the ERD source live on Google Drive. Read from Drive when checking latest requirements, task assignments, or ERD changes; do **not** duplicate `.docx`/`.xlsx` files into Git, and do **not** mutate Drive files unless explicitly asked by the user.

- **Project Docs Folder (`Bo_mau_tai_lieu_do_an`)**:
  - ID: `1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc`
  - URL: https://drive.google.com/drive/folders/1MKDa4n4dJsdqDW1BUDX5JVI-U_Lb71vc
  - Key files: `1_Project_Tracking.xlsx` (`11JiX1EK8WBgUc5kNzhGVfzXs7fALmEjg`), `2_RDS_Document.docx` (`11-KTceBilTS-9sQhLmTpkl6vQv-lfB_l`), `3_SDS_Document.docx` (`1bS2gBjfRddrW0QLfAcnKoJpq14whAD52`), `Bien_ban_hop/` (`10NlLNmCsunvQ3CbFq-sRv4HNp0VMeXh9`)
- **ERD Diagram (`CVProof.drawio`)**:
  - ID: `1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz`
  - URL: https://drive.google.com/file/d/1y8Sjr_dY70Lk1NssPopZ11JgEIXWRGRz/view?usp=drivesdk

See `docs/DRIVE_LINKS.md` for the full index.

## Safety & Secret Hygiene
- Never commit `.env`, `application-local.*`, Gemini API keys, GitHub OAuth secrets, or database passwords.
- Update `.env.example` whenever a new required environment variable is introduced.
