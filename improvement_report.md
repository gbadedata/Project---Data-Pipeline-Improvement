# Project — Data Pipeline Improvement & Efficiency Simulation

## Objective
Identify inefficiencies in a manual reporting workflow and redesign it into a reliable, auditable pipeline that reduces manual effort and improves data governance.

---

## Current State (Before)
### Workflow
- Manual SQL execution in DB Browser
- Copy/paste results into Excel
- Repeated formatting per run
- Manual naming of output files
- Outputs vary across runs

### Key risks
- Human error (copy/paste, wrong query, missing headers)
- Inconsistent outputs (column order, naming)
- No validation log or proof of checks
- Weak auditability (no timestamp, no traceability)
- Hard to reproduce outputs quickly under pressure

---

## Improved State (After)
### Redesign implemented
- SQL logic stored as scripts (version-controlled)
- Dedicated export-ready views enforce:
  - standard column order
  - consistent naming
  - extracted_at timestamp for traceability
- Exports written to a controlled folder (`improved_state/outputs/`)
- Validation checklist documented (minimum controls)

### Operational benefits
- Faster reruns (less manual handling)
- Reduced chance of formatting/header errors
- Improved traceability (timestamp in every export)
- More consistent stakeholder delivery
- Clearer governance and audit trail

---

## Before vs After (comparison)
| Dimension | Before | After |
|---|---|---|
| Repeatability | Low | High |
| Error risk | High | Reduced |
| Traceability | Weak | Strong (extracted_at + scripts) |
| Audit trail | None | Documented + evidence screenshots |
| Output consistency | Variable | Standardised |

---

## What this proves
This project demonstrates the ability to:
- Identify operational inefficiencies
- Redesign workflows for reliability and governance
- Produce standardised outputs under a repeatable process
- Think like a Data Operations Analyst (not just a report builder)
