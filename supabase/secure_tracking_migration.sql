-- Secure order tracking: opt-in per job, secret random code, no product/brand/name on the public page.
--
-- Run once in the Supabase SQL Editor for the project used by this app.
-- Safe to run more than once. It does NOT remove or change the old public functions
-- (get_job_status / get_jobs_by_ticket); see the last section for when to close them.
--
-- How it works:
--  * Normal quick jobs: tracked = false, nothing can be looked up on the web.
--  * Special jobs (long / valuable): the app sets tracked = true and stores a random
--    track_token (12+ chars, generated on the device with crypto.getRandomValues).
--  * The public page tehtaankatusuutari.fi/seuranta calls get_tracked_job(token) and gets
--    only: status, estimated delivery date and the note written for the customer.
--  * After a job is handed over (status 'done') the code stops working after 30 days.

ALTER TABLE jobs ADD COLUMN IF NOT EXISTS tracked BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS track_token TEXT;
-- How the handover was verified: 'code' (pickup code on the receipt), 'id' (ID checked),
-- 'phone' (last 4 digits of the phone number) or 'none'
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS handover_check TEXT;
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS delivered_at TIMESTAMPTZ;

CREATE UNIQUE INDEX IF NOT EXISTS jobs_track_token_uidx ON jobs (track_token) WHERE track_token IS NOT NULL;

ALTER TABLE jobs DROP CONSTRAINT IF EXISTS jobs_track_token_len;
ALTER TABLE jobs ADD CONSTRAINT jobs_track_token_len CHECK (track_token IS NULL OR length(track_token) >= 12);

-- Public lookup. SECURITY DEFINER so the anonymous role never needs direct table access.
CREATE OR REPLACE FUNCTION get_tracked_job(k TEXT)
RETURNS TABLE(status TEXT, date TEXT, customer_note TEXT)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF k IS NULL OR length(k) < 12 OR length(k) > 40 THEN
    RETURN;
  END IF;
  RETURN QUERY
  SELECT j.status, j.date, j.customer_note
  FROM jobs j
  WHERE j.tracked = true
    AND j.track_token = upper(k)
    AND NOT (j.status = 'done'
             AND j.delivered_at IS NOT NULL
             AND j.delivered_at::timestamptz < now() - interval '30 days')
  LIMIT 1;
END;
$$;

REVOKE ALL ON FUNCTION get_tracked_job(TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION get_tracked_job(TEXT) TO anon, authenticated;

-- If PostgREST does not pick up the new function immediately:
NOTIFY pgrst, 'reload schema';

-- ---------------------------------------------------------------------------------------
-- LATER (on launch day, once the new app version is in use and the website links the new page):
-- close the old, guessable public lookups. Do NOT run this earlier if you still want them.
--
--   REVOKE EXECUTE ON FUNCTION get_job_status(TEXT) FROM PUBLIC, anon;
--   REVOKE EXECUTE ON FUNCTION get_jobs_by_ticket(TEXT) FROM PUBLIC, anon;
-- ---------------------------------------------------------------------------------------
