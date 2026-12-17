-- Condition notes taken at drop-off ("Vastaanottokunto / huomiot"), printed on the receipt
-- and the condition report. Run once in the Supabase SQL Editor. Safe to run again.
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS condition_note TEXT;
