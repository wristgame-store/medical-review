-- Dhaka-only data collection batch: BIRDEM General Hospital official doctor directory.
-- Names and specialty labels are taken from BIRDEM's own doctor/department pages.
-- Qualifications are included only where the official page displayed them; otherwise blank.
-- All new entries remain draft for verification. Existing doctor records are linked, not duplicated.
-- Sources: https://www.birdembd.org/doctor and https://birdembd.org/departmentDetail/1 ; checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-faruque-pathan','Prof. Md. Faruque Pathan','Prof. Md. Faruque Pathan','Endocrinology & Diabetology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Md. Faruque Pathan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-faruque-pathan','endocrinology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-faruque-pathan') AND EXISTS (SELECT 1 FROM specialties WHERE id='endocrinology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-faruque-pathan','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-faruque-pathan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-kawsar-sardar','Prof. Kawsar Sardar','Prof. Kawsar Sardar','Pain Medicine',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Kawsar Sardar')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-kawsar-sardar','pain-medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-kawsar-sardar') AND EXISTS (SELECT 1 FROM specialties WHERE id='pain-medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-kawsar-sardar','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-kawsar-sardar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-zahid-alam','Prof. Md. Zahid Alam','Prof. Md. Zahid Alam','Cardiology','MBBS, FCPS (Internal Medicine)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Md. Zahid Alam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-zahid-alam','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-zahid-alam') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-zahid-alam','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-zahid-alam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-puravi-rani-dev-nath','Prof. Puravi Rani Dev Nath','Prof. Puravi Rani Dev Nath','Ophthalmology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Puravi Rani Dev Nath')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-puravi-rani-dev-nath','eye' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-puravi-rani-dev-nath') AND EXISTS (SELECT 1 FROM specialties WHERE id='eye');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-puravi-rani-dev-nath','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-puravi-rani-dev-nath') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-rumana-habib','Dr. Rumana Habib','Dr. Rumana Habib','Neurology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Rumana Habib')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-rumana-habib','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-rumana-habib') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-rumana-habib','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-rumana-habib') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-faria-afsana','Dr. Faria Afsana','Dr. Faria Afsana','Endocrinology & Diabetology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Faria Afsana')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-faria-afsana','endocrinology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-faria-afsana') AND EXISTS (SELECT 1 FROM specialties WHERE id='endocrinology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-faria-afsana','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-faria-afsana') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-tufayel-ahmed-chowdhury','Dr. Tufayel Ahmed Chowdhury','Dr. Tufayel Ahmed Chowdhury','Nephrology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Tufayel Ahmed Chowdhury')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-tufayel-ahmed-chowdhury','nephrology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tufayel-ahmed-chowdhury') AND EXISTS (SELECT 1 FROM specialties WHERE id='nephrology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-tufayel-ahmed-chowdhury','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tufayel-ahmed-chowdhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-bakhtiar-ahmed','Dr. Bakhtiar Ahmed','Dr. Bakhtiar Ahmed','General & Laparoscopic Surgery','MPH, FCPS (Surgery)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Bakhtiar Ahmed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-bakhtiar-ahmed','general-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-bakhtiar-ahmed') AND EXISTS (SELECT 1 FROM specialties WHERE id='general-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-bakhtiar-ahmed','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-bakhtiar-ahmed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-tareen-ahmed','Dr. Tareen Ahmed','Dr. Tareen Ahmed','Endocrinology & Diabetology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Tareen Ahmed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-tareen-ahmed','endocrinology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tareen-ahmed') AND EXISTS (SELECT 1 FROM specialties WHERE id='endocrinology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-tareen-ahmed','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tareen-ahmed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-ezharul-haque','Prof. Md. Ezharul Haque','Prof. Md. Ezharul Haque','General & Laparoscopic Surgery','MBBS, C.Med, MS (Surgery)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Md. Ezharul Haque')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-ezharul-haque','general-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-ezharul-haque') AND EXISTS (SELECT 1 FROM specialties WHERE id='general-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-ezharul-haque','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-ezharul-haque') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-samiron-kumar-mondal','Prof. Samiron Kumar Mondal','Prof. Samiron Kumar Mondal','General & Laparoscopic Surgery','MBBS, FCPS (Surgery)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Samiron Kumar Mondal')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-samiron-kumar-mondal','general-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-samiron-kumar-mondal') AND EXISTS (SELECT 1 FROM specialties WHERE id='general-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-samiron-kumar-mondal','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-samiron-kumar-mondal') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-tareq-mahmud-bhuiyan','Prof. Tareq Mahmud Bhuiyan','Prof. Tareq Mahmud Bhuiyan','Gastroenterology & Hepatobiliary Disorders','MBBS, FCPS (Medicine)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Tareq Mahmud Bhuiyan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-tareq-mahmud-bhuiyan','gastro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tareq-mahmud-bhuiyan') AND EXISTS (SELECT 1 FROM specialties WHERE id='gastro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-tareq-mahmud-bhuiyan','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-tareq-mahmud-bhuiyan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-sm-rezaul-irfan','Dr. S.M. Rezaul Irfan','Dr. S.M. Rezaul Irfan','Cardiology','MBBS, CCD (Diabetology), FCPS (Medicine)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. S.M. Rezaul Irfan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-sm-rezaul-irfan','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sm-rezaul-irfan') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-sm-rezaul-irfan','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sm-rezaul-irfan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-kamrul-ahasan','Prof. Md. Kamrul Ahasan','Prof. Md. Kamrul Ahasan','Dermatology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Md. Kamrul Ahasan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-kamrul-ahasan','skin' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-kamrul-ahasan') AND EXISTS (SELECT 1 FROM specialties WHERE id='skin');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-kamrul-ahasan','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-kamrul-ahasan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-ashraf-uddin-ahmed','Dr. Md. Ashraf Uddin Ahmed','Dr. Md. Ashraf Uddin Ahmed','Internal Medicine',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Ashraf Uddin Ahmed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-ashraf-uddin-ahmed','medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-ashraf-uddin-ahmed') AND EXISTS (SELECT 1 FROM specialties WHERE id='medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-ashraf-uddin-ahmed','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-ashraf-uddin-ahmed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-badhan-kumar-dey','Dr. Badhan Kumar Dey','Dr. Badhan Kumar Dey','ENT, Head & Neck Surgery',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Badhan Kumar Dey')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-badhan-kumar-dey','ent' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-badhan-kumar-dey') AND EXISTS (SELECT 1 FROM specialties WHERE id='ent');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-badhan-kumar-dey','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-badhan-kumar-dey') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-raihan-anwar','Dr. Raihan Anwar','Dr. Raihan Anwar','Plastic & Aesthetic Surgery',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Raihan Anwar')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-raihan-anwar','plastic-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-raihan-anwar') AND EXISTS (SELECT 1 FROM specialties WHERE id='plastic-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-raihan-anwar','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-raihan-anwar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-sanjida-akhter','Dr. Sanjida Akhter','Dr. Sanjida Akhter','Neurology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Sanjida Akhter')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-sanjida-akhter','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sanjida-akhter') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-sanjida-akhter','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sanjida-akhter') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-abul-khair-ahmed-zaman','Dr. Abul Khair Ahmed Zaman','Dr. Abul Khair Ahmed Zaman','Physical Medicine & Rehabilitation',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Abul Khair Ahmed Zaman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-abul-khair-ahmed-zaman','physical-medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-abul-khair-ahmed-zaman') AND EXISTS (SELECT 1 FROM specialties WHERE id='physical-medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-abul-khair-ahmed-zaman','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-abul-khair-ahmed-zaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-nasim-jahan','Dr. Nasim Jahan','Dr. Nasim Jahan','Psychiatry',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Nasim Jahan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-nasim-jahan','psychiatry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-nasim-jahan') AND EXISTS (SELECT 1 FROM specialties WHERE id='psychiatry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-nasim-jahan','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-nasim-jahan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-hasna-fahmima-haque','Dr. Hasna Fahmima Haque','Dr. Hasna Fahmima Haque','Internal Medicine',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Hasna Fahmima Haque')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-hasna-fahmima-haque','medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-hasna-fahmima-haque') AND EXISTS (SELECT 1 FROM specialties WHERE id='medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-hasna-fahmima-haque','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-hasna-fahmima-haque') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-wasim-mohosin-ul-haque','Prof. Wasim Md. Mohosin Ul Haque','Prof. Wasim Md. Mohosin Ul Haque','Nephrology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Wasim Md. Mohosin Ul Haque')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-wasim-mohosin-ul-haque','nephrology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-wasim-mohosin-ul-haque') AND EXISTS (SELECT 1 FROM specialties WHERE id='nephrology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-wasim-mohosin-ul-haque','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-wasim-mohosin-ul-haque') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-sabrina-yesmin','Dr. Sabrina Yesmin','Dr. Sabrina Yesmin','Rheumatology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Sabrina Yesmin')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-sabrina-yesmin','rheumatology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sabrina-yesmin') AND EXISTS (SELECT 1 FROM specialties WHERE id='rheumatology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-sabrina-yesmin','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sabrina-yesmin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-sumon-kanti-mojumdar','Dr. Sumon Kanti Mojumdar','Dr. Sumon Kanti Mojumdar','Rheumatology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Sumon Kanti Mojumdar')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-sumon-kanti-mojumdar','rheumatology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sumon-kanti-mojumdar') AND EXISTS (SELECT 1 FROM specialties WHERE id='rheumatology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-sumon-kanti-mojumdar','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-sumon-kanti-mojumdar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-farzana-bilquis-ibrahim','Dr. Farzana Bilquis Ibrahim','Dr. Farzana Bilquis Ibrahim','Plastic & Aesthetic Surgery','FCPS (Surgery), FCPS (Plastic Surgery)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Farzana Bilquis Ibrahim')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-farzana-bilquis-ibrahim','plastic-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-farzana-bilquis-ibrahim') AND EXISTS (SELECT 1 FROM specialties WHERE id='plastic-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-farzana-bilquis-ibrahim','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-farzana-bilquis-ibrahim') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-mirza-shariful-haque','Dr. Mirza Shariful Haque','Dr. Mirza Shariful Haque','Internal Medicine',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Mirza Shariful Haque')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-mirza-shariful-haque','medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-mirza-shariful-haque') AND EXISTS (SELECT 1 FROM specialties WHERE id='medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-mirza-shariful-haque','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-mirza-shariful-haque') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-md-anwarul-islam','Dr. Md. Anwarul Islam','Dr. Md. Anwarul Islam','Plastic & Aesthetic Surgery',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Anwarul Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-md-anwarul-islam','plastic-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-md-anwarul-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='plastic-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-md-anwarul-islam','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-md-anwarul-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-masuda-joya','Dr. Masuda Joya','Dr. Masuda Joya','General & Laparoscopic Surgery','MBBS (DU), MS (Surgery)','https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Masuda Joya')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-masuda-joya','general-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-masuda-joya') AND EXISTS (SELECT 1 FROM specialties WHERE id='general-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-masuda-joya','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-masuda-joya') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'birdem-md-motiur-rahaman','Dr. Md. Motiur Rahaman','Dr. Md. Motiur Rahaman','Neurology',NULL,'https://www.birdembd.org/doctor','BIRDEM official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Motiur Rahaman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'birdem-md-motiur-rahaman','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-md-motiur-rahaman') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'birdem-md-motiur-rahaman','dghs-32054',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='birdem-md-motiur-rahaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'lab-feroz-amin','dghs-32054',0 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='lab-feroz-amin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'gl-farhana-afroz','dghs-32054',0 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='gl-farhana-afroz') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-32054');
