-- Default price per catalog item (used to auto-fill the price in the intake form).
-- Run once in the Supabase SQL editor.
ALTER TABLE catalog_items ADD COLUMN IF NOT EXISTS price numeric;
