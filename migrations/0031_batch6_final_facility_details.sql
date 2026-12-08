-- Fill verifiable address/contact details for two previously unlocated Batch 6 records.
UPDATE hospitals
SET area_en='Nawabpur',area_bn='নবাবপুর',address_en='2 Nawabpur Road, Dhaka-1100',website='https://www.islamia.org.bd/',source_checked_at='2026-12-08'
WHERE id='dghs-23198' AND status='published';

UPDATE hospitals
SET area_en='Bangshal',area_bn='বংশাল',address_en='PC74+J45, Nawabazar, Bangshal, Dhaka-1100',phone='02-57390860; 02-57390267',email='dmghdscc@gmail.com; drprakash1962@gmail.com',website='https://dscc.gov.bd/',source_checked_at='2026-12-08'
WHERE id='dghs-24656' AND status='published';
