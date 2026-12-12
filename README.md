# BanglaPGx Demo

> **DEMO – synthetic data – not for clinical use**

A prototype of an RNA-seq-driven pharmacogenomic decision-support platform for Bangladesh.

## Quick Start (Local)

```bash
make setup
make dev
```

- Backend API: http://localhost:8000 (Health check: `GET /api/v1/health`)
- Frontend UI: http://localhost:5173

## Run Tests

```bash
make test
```

## Milestone Status

- **M0 (Scaffold):** Repo structure, `Makefile`, FastAPI `/api/v1/health`, React + Vite + Tailwind + i18n (EN/বাংলা) scaffold, mandatory DEMO banner, bundled `NotoSansBengali` fonts.
