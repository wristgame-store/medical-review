-- DocRating Dhaka Batch 4 supplemental neighborhood corrections.
UPDATE hospitals SET area_en='Mohakhali',area_bn='মহাখালী',source_checked_at='2026-12-08' WHERE status='published' AND id IN ('dghs-23026','dghs-25259');
