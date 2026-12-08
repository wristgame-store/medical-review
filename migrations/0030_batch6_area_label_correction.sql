-- Correct the Bengali area label for Bangshal after the Batch 6 normalization.
UPDATE hospitals SET area_bn='বংশাল',source_checked_at='2026-12-08' WHERE status='published' AND district_en='Dhaka' AND area_en='Bangshal';
