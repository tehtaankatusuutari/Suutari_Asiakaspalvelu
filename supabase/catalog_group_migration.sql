-- Lets each product/repair in the catalog carry its own group for the intake buttons
-- (kengat, merkki, laukut, vaatteet, muut). Empty = the app picks the group automatically
-- from the name. Run once in the Supabase SQL Editor. Safe to run again.
ALTER TABLE catalog_items ADD COLUMN IF NOT EXISTS grp text;
