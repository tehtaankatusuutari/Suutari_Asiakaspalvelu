-- Security hardening. Run in the Supabase SQL Editor.
--
-- PART 1 (recommended, safe): stop anonymous visitors from LISTING the photo bucket.
-- Before this, anyone holding the public client key could list every file name in
-- "job-photos" and download customers' photos. The bucket stays public, so photo
-- links already stored in jobs (and shown in the app) keep working; only the
-- file listing is limited to logged-in staff.
DROP POLICY IF EXISTS "Public read job photos" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated read job photos" ON storage.objects;
CREATE POLICY "Authenticated read job photos" ON storage.objects
  FOR SELECT TO authenticated USING (bucket_id = 'job-photos');

-- PART 2 (decide first): close the old, guessable public order lookups.
-- The live site (tehtaankatusuutari.fi/seuranta) only uses get_tracked_job(), so
-- these two are used by the OLD track.html page only. After running them, old
-- tracking links/QR codes that use job numbers or card numbers stop working.
-- Uncomment to apply:
--
-- REVOKE EXECUTE ON FUNCTION get_job_status(TEXT) FROM PUBLIC, anon;
-- REVOKE EXECUTE ON FUNCTION get_jobs_by_ticket(TEXT) FROM PUBLIC, anon;
