-- Address-based corrections for facilities that were previously placed in adjacent Dhaka neighborhoods.
UPDATE hospitals SET area_en='Moghbazar',area_bn='মগবাজার',source_checked_at='2026-12-08' WHERE status='published' AND id IN ('dghs-25326','dghs-29347');
UPDATE hospitals SET area_en='Malibagh',area_bn='মালিবাগ',source_checked_at='2026-12-08' WHERE status='published' AND id IN ('dghs-21213','dghs-33015','dghs-26399','dghs-29628','dghs-38044');
UPDATE hospitals SET area_en='Shantinagar',area_bn='শান্তিনগর',source_checked_at='2026-12-08' WHERE status='published' AND id IN ('dghs-34583','dghs-21307');
UPDATE hospitals SET area_en='Shahjahanpur',area_bn='শাহজাহানপুর',source_checked_at='2026-12-08' WHERE status='published' AND id='dghs-30467';
UPDATE hospitals SET area_en='Rampura',area_bn='রামপুরা',source_checked_at='2026-12-08' WHERE status='published' AND id='dghs-20058';
UPDATE hospitals SET area_en='Banshree',area_bn='বনশ্রী',source_checked_at='2026-12-08' WHERE status='published' AND id IN ('dghs-20047','dghs-28662');
