-- Dhaka-only data collection batch: NITOR official doctor roster.
-- All entries remain draft because the public roster lists names and ranks but does not
-- provide individual qualifications or exact specialty details on the listing page.
-- Missing phone, email, qualifications, and chamber schedules are intentionally blank.
-- Source: https://nitor.gov.bd/doctor/ (pages 1-3); checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-golam-sarwar','Dr. Md. Golam Sarwar','Dr. Md. Golam Sarwar','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Golam Sarwar')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-tofayel-hossain','Dr. Md Tofayel Hossain','Dr. Md Tofayel Hossain','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md Tofayel Hossain')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-abdullah-al-mahmood-bilal','Dr Abdullah Al Mahmood Bilal','Dr Abdullah Al Mahmood Bilal','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr Abdullah Al Mahmood Bilal')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-mamun-or-rashid','Dr. Md. Mamun-or-rashid','Dr. Md. Mamun-or-rashid','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Mamun-or-rashid')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-mamun-rashid-bhuiya','Dr Mamun Rashid Bhuiya','Dr Mamun Rashid Bhuiya','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr Mamun Rashid Bhuiya')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-jabin-akhter','Dr. Jabin Akhter','Dr. Jabin Akhter','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Jabin Akhter')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-kamruzzaman','Dr. Md. Kamruzzaman','Dr. Md. Kamruzzaman','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Kamruzzaman')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-maruf-alam-chowdhury','Dr. Maruf Alam Chowdhury','Dr. Maruf Alam Chowdhury','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Maruf Alam Chowdhury')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-mir-hamidur-rahman','Dr. Mir Hamidur Rahman','Dr. Mir Hamidur Rahman','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Mir Hamidur Rahman')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-monirul-islam','Dr. Md. Monirul Islam','Dr. Md. Monirul Islam','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Monirul Islam')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-enamul-hakim','Dr. Mohammad Enamul Hakim','Dr. Mohammad Enamul Hakim','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Mohammad Enamul Hakim')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-aktaruzzaman','Dr. A. H. M. Aktaruzzaman','Dr. A. H. M. Aktaruzzaman','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. A. H. M. Aktaruzzaman')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-moinuddin-hossain-khan','Dr. Moinuddin Hossain Khan','Dr. Moinuddin Hossain Khan','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Moinuddin Hossain Khan')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-shyamal-chandra-debnath','Dr Shyamal Chandra Debnath','Dr Shyamal Chandra Debnath','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr Shyamal Chandra Debnath')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-abdur-rob','Dr. Md. Abdur Rob','Dr. Md. Abdur Rob','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Abdur Rob')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-jahangir-alam','Dr. Md. Jahangir Alam','Dr. Md. Jahangir Alam','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Jahangir Alam')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-zahiruddin','Dr. Akm Zahiruddin','Dr. Akm Zahiruddin','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Akm Zahiruddin')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-abdur-rashid','Prof. Dr. Md. Abdur Rashid','Prof. Dr. Md. Abdur Rashid','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Abdur Rashid')));
INSERT INTO doctors (id,name_bn,name_en,source_url,source_name,source_checked_at,status)
SELECT 'nitor-moinuddin-ahmed-choudhury','Dr. Moinuddin Ahmed Choudhury','Dr. Moinuddin Ahmed Choudhury','https://nitor.gov.bd/doctor/','NITOR official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Moinuddin Ahmed Choudhury')));
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-golam-sarwar','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-golam-sarwar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-tofayel-hossain','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-tofayel-hossain') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-abdullah-al-mahmood-bilal','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-abdullah-al-mahmood-bilal') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-mamun-or-rashid','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-mamun-or-rashid') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-mamun-rashid-bhuiya','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-mamun-rashid-bhuiya') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-jabin-akhter','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-jabin-akhter') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-kamruzzaman','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-kamruzzaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-maruf-alam-chowdhury','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-maruf-alam-chowdhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-mir-hamidur-rahman','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-mir-hamidur-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-monirul-islam','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-monirul-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-enamul-hakim','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-enamul-hakim') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-aktaruzzaman','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-aktaruzzaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-moinuddin-hossain-khan','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-moinuddin-hossain-khan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-shyamal-chandra-debnath','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-shyamal-chandra-debnath') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-abdur-rob','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-abdur-rob') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-jahangir-alam','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-jahangir-alam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-zahiruddin','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-zahiruddin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-abdur-rashid','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-abdur-rashid') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'nitor-moinuddin-ahmed-choudhury','dghs-13',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='nitor-moinuddin-ahmed-choudhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-13');
