-- Korjaus (work) list with default prices. Run in the Supabase SQL editor
-- AFTER catalog_items exists. Safe to run again: existing names just get the new price.
INSERT INTO catalog_items (kind, name, price) VALUES
  ('work', 'Ompelut 1', 15),
  ('work', 'Ompelut 2', 20),
  ('work', 'Laukku korjaus', 25),
  ('work', 'Liimaukset', 20),
  ('work', 'Korkolaput', 30),
  ('work', 'Korkolaput + puolipohjat pienet', 55),
  ('work', 'Puolipohjat', 30),
  ('work', 'Venytys', 25),
  ('work', 'Vetoketjun korjaus', 25),
  ('work', 'Vetoketjun vaihto kengät', 35),
  ('work', 'Vetoketjun vaihto saapat', 45),
  ('work', 'Vetoketjun vaihto takki', 120),
  ('work', 'Korkolaput + puolipohjat isot', 65),
  ('work', 'Kahvat vaihto LV', 120),
  ('work', 'Kahvat vaihto', 80),
  ('work', 'Kengät Hoito', 25),
  ('work', 'Laukku Hoito', 30),
  ('work', 'Vaate korjamo', 20),
  ('work', 'Laukku Maala', 70),
  ('work', 'Kiillattu', 25),
  ('work', 'Puhdistus', 25),
  ('work', 'Hihnan korjaus', 25),
  ('work', 'Nappi vaihto', 10),
  ('work', 'Huolto', 35)
ON CONFLICT (kind, name) DO UPDATE SET price = EXCLUDED.price;
