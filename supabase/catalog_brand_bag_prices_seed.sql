-- Brand-bag repair prices (Dec 2026). Run in the Supabase SQL Editor AFTER catalog_items exists.
-- Safe to run again: existing names just get the new price.
-- Not included (price still empty): Kahvojen uusinta, Hihnan kiinnikkeen uusinta,
-- Nahkaosan uusinta, Vetoketjun nahkaosien uusinta.
INSERT INTO catalog_items (kind, name, price) VALUES
  ('work', 'Kahvat vaihto LV', 120),
  ('work', 'Kahvat vaihto', 120),
  ('work', 'Reunojen kunnostus', 40),
  ('work', 'Nahan puhdistus ja värin elvytys', 90)
ON CONFLICT (kind, name) DO UPDATE SET price = EXCLUDED.price;
