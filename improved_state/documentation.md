# Improved State — Reliable, Auditable Reporting Pipeline

## Objective
Redesign the manual reporting workflow into a standardised pipeline that produces consistent outputs with traceability and reduced manual effort.

## New pipeline design
1. SQL logic is stored in version-controlled scripts.
2. Views provide stable “reporting interfaces” over base tables.
3. Exports use a consistent folder structure and file naming convention.
4. Every export adds a run timestamp (`extracted_at`) for traceability.
5. A validation checklist and run log provide an audit trail.

## Standard folder naming (enforced)
- improved_state/sql/            SQL scripts only
- improved_state/outputs/        exported artefacts only

## Output naming convention (enforced)
snake_case, consistent, view-aligned:
- asset_status_summary.csv
- installs_monthly.csv
- events_monthly.csv
- exception_summary.csv

## Validation checklist (minimum controls)
Before delivering outputs:
- Row counts are non-zero for each export
- No missing headers
- Numeric fields are numeric (counts not stored as text)
- Date formats are consistent (YYYY-MM)
- Exception totals reconcile to detail extracts (where applicable)

## Audit trail
Each run is traceable via:
- script versions in `improved_state/sql/`
- run timestamp (`extracted_at`)
- exported files in `improved_state/outputs/`
- screenshots as evidence of execution and output delivery
