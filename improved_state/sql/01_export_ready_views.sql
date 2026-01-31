-- Project: Export-ready views with audit fields (extracted_at)
PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS vw_asset_status_summary_export;
DROP VIEW IF EXISTS vw_installs_monthly_export;
DROP VIEW IF EXISTS vw_events_monthly_export;
DROP VIEW IF EXISTS vw_exception_summary_export;

-- 1) Asset status summary (export-ready)
CREATE VIEW vw_asset_status_summary_export AS
SELECT
  CURRENT_TIMESTAMP AS extracted_at,
  region,
  meter_type,
  status,
  COUNT(*) AS asset_count
FROM meter_asset
GROUP BY region, meter_type, status;

-- 2) Monthly installs (export-ready)
CREATE VIEW vw_installs_monthly_export AS
SELECT
  CURRENT_TIMESTAMP AS extracted_at,
  substr(install_date, 1, 7) AS install_month,
  region,
  meter_type,
  COUNT(*) AS installs
FROM meter_asset
GROUP BY substr(install_date, 1, 7), region, meter_type;

-- 3) Monthly events (export-ready)
CREATE VIEW vw_events_monthly_export AS
SELECT
  CURRENT_TIMESTAMP AS extracted_at,
  substr(event_date, 1, 7) AS event_month,
  event_type,
  source_system,
  COUNT(*) AS event_count
FROM meter_event
GROUP BY substr(event_date, 1, 7), event_type, source_system;

-- 4) Exception summary (export-ready)
CREATE VIEW vw_exception_summary_export AS
WITH
missing_id AS (
  SELECT 'MISSING_MPAN_MPRN' AS issue_type, COUNT(*) AS cnt
  FROM meter_asset
  WHERE mpan_mprn IS NULL
),
dup_id AS (
  SELECT 'DUPLICATE_MPAN_MPRN' AS issue_type, COUNT(*) AS cnt
  FROM (
    SELECT mpan_mprn
    FROM meter_asset
    WHERE mpan_mprn IS NOT NULL
    GROUP BY mpan_mprn
    HAVING COUNT(*) > 1
  )
),
removal_before_install AS (
  SELECT 'REMOVAL_BEFORE_INSTALL' AS issue_type, COUNT(*) AS cnt
  FROM meter_asset
  WHERE removal_date IS NOT NULL AND removal_date < install_date
),
removed_without_date AS (
  SELECT 'REMOVED_WITHOUT_DATE' AS issue_type, COUNT(*) AS cnt
  FROM meter_asset
  WHERE status='REMOVED' AND removal_date IS NULL
),
event_before_install AS (
  SELECT 'EVENT_BEFORE_INSTALL' AS issue_type, COUNT(*) AS cnt
  FROM meter_event e
  JOIN meter_asset a ON a.meter_id = e.meter_id
  WHERE e.event_date < a.install_date
),
negative_reading AS (
  SELECT 'NEGATIVE_READING' AS issue_type, COUNT(*) AS cnt
  FROM meter_event
  WHERE event_type='READING' AND reading_value < 0
),
status_mismatch AS (
  SELECT 'STATUS_MISMATCH' AS issue_type, COUNT(*) AS cnt
  FROM meter_asset a
  JOIN meter_event e ON e.meter_id = a.meter_id
  WHERE e.event_type='STATUS_CHANGE' AND a.status <> e.new_status
)
SELECT
  CURRENT_TIMESTAMP AS extracted_at,
  issue_type,
  cnt
FROM missing_id
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM dup_id
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM removal_before_install
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM removed_without_date
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM event_before_install
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM negative_reading
UNION ALL SELECT CURRENT_TIMESTAMP, issue_type, cnt FROM status_mismatch;
