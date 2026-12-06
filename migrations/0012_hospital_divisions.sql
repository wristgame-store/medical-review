-- DocRating: add division metadata to hospitals.
-- Existing Dhaka facilities are tagged from their stored address; other hospitals
-- must be assigned a division when added or edited by an administrator.
ALTER TABLE hospitals ADD COLUMN division_bn TEXT;
ALTER TABLE hospitals ADD COLUMN division_en TEXT;

UPDATE hospitals
SET division_bn = 'ঢাকা', division_en = 'Dhaka'
WHERE division_en IS NULL
  AND (area_en LIKE '%Dhaka%' OR address_en LIKE '%Dhaka%');

CREATE INDEX IF NOT EXISTS idx_hospitals_division
ON hospitals(division_en, status);
