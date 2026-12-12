# BanglaPGx demo – agent instructions

## Project
A demo of an RNA-seq-driven pharmacogenomic decision-support platform for
Bangladesh (CYP450-guided drug and dose suggestions, cancer first).
This is a DEMO on SYNTHETIC data. It is not a clinical tool.

## Non-negotiable rules
1. Every UI page and PDF shows: "DEMO – synthetic data – not for clinical use".
2. Never use real patient data. Never invent real hospital/patient names.
3. Never invent clinical rules, doses, allele function tables or guideline
   statements. Content in knowledge/*.json is entered by the human owner
   from CPIC/PharmGKB/drug labels. If missing, leave the placeholder
   "VERIFY" and tell the owner. Do not fill from memory.
4. The recommendation layer is deterministic rules only. ML output, if any,
   is a separate clearly-labelled panel.
5. The system must abstain (indeterminate) when data quality is poor,
   instead of guessing. Abstention reasons are shown to the user.
6. The tool supports, and never replaces, clinical judgement. No automatic
   prescribing.
7. All user-visible text goes through i18n (en + bn). No hard-coded strings.
8. Do not change the chosen tech stack or folder structure without asking.

## Stack
FastAPI + SQLAlchemy 2 + Alembic + Pydantic v2 + pytest (backend);
React 18 + Vite + TypeScript + Tailwind + TanStack Query + Recharts +
react-i18next (frontend); SQLite; WeasyPrint for PDF; Noto Sans Bengali.

## Working style
- Work on one milestone at a time; the owner will name it.
- Before coding a milestone: restate the acceptance criteria and list files
  you will create or change. Wait for "go" only if something is ambiguous.
- Write tests with the code. Run them. Do not claim success without output.
- Keep functions small and typed. Scoring and rules code must be pure and
  unit-tested.
- After each milestone: update docs, give a short changelog, and list any
  assumptions or items needing human verification.
- Prefer simple solutions. No new dependency without stating why.
