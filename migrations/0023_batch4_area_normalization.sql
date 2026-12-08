-- Normalize alternate DGHS area labels into the Dhaka neighborhood names used by DocRating.
UPDATE hospitals SET area_en='Sher-e-Bangla Nagar',area_bn='শেরেবাংলা নগর',source_checked_at='2026-12-08' WHERE status='published' AND district_en='Dhaka' AND lower(area_en) IN ('sher-e-bangla nagar','sher-e-bangla nagar, dhaka');
UPDATE hospitals SET area_en='Tejgaon',area_bn='তেজগাঁও',source_checked_at='2026-12-08' WHERE status='published' AND district_en='Dhaka' AND area_en='Tejgaon Ind. Area';
