-- Lab-Brain V96: remove ONLY the retired Ultrasound module's dedicated tables.
-- Review before running. This script is intentionally NOT executed by server.js.
-- It does not touch app_state, app_state_backups, users, finance, payroll, or other modules.
BEGIN;
DROP TABLE IF EXISTS public.ultrasound_case_attachments;
DROP TABLE IF EXISTS public.ultrasound_case_versions;
DROP TABLE IF EXISTS public.ultrasound_cases;
DROP TABLE IF EXISTS public.ultrasound_settings;
COMMIT;
