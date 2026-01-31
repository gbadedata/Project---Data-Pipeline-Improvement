# Project — Data Pipeline Improvement & Efficiency Simulation

This project demonstrates:
- continuous improvement of data pipelines
- secure, well-managed reporting outputs
- initiative to question and improve processes
- auditability and reduced manual effort

## Objective
Identify inefficiencies in an existing manual reporting process and redesign it for reliability, standardisation, and traceability.

## Current vs Improved
- **Current state:** manual SQL execution + copy/paste to Excel, inconsistent outputs, no audit trail  
- **Improved state:** export-ready SQL views + standard CSV outputs with timestamps + documented validation controls

## Folder Structure
- `current_state/` — baseline manual process documentation
- `improved_state/` — improved SQL + outputs + documentation
- `diagrams/` — architecture / data flow diagram
- `screenshots/` — evidence of execution and outputs
- `improvement_report.md` — before vs after analysis

## How to run (Improved State)
1. Open the SQLite database `asset_ops.db` locally (not committed to GitHub).
2. Run:
   - `improved_state/sql/01_export_ready_views.sql`
3. Verify export views exist:
   - `vw_asset_status_summary_export`
   - `vw_installs_monthly_export`
   - `vw_events_monthly_export`
   - `vw_exception_summary_export`
4. Export each view to CSV into:
   - `improved_state/outputs/`

## Architecture (Data Flow)
See: `diagrams/data_flow.png`

Flow:
SQLite DB → Export-ready Views → Standard CSV Exports → Excel/Power BI → Stakeholders

## Notes on security
The database file is intentionally excluded from version control using `.gitignore`.
