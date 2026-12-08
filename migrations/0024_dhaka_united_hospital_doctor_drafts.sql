-- Dhaka-only data collection batch: United Hospital official consultant profiles.
-- Only details shown on the hospital's own profile pages are recorded; entries remain draft.
-- Source profile URLs are stored individually. Missing contact details and schedules are blank.
-- Checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'united-ashraf-a-sheikh','Dr. Ashraf A. Sheikh','Dr. Ashraf A. Sheikh','Paediatrics','MBBS, DCH (Glasgow), MRCP (London), MRCP (Ireland)','https://beta.uhlbd.com/consultant/ashraf-a-sheikh','United Hospital official consultant profile','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Ashraf A. Sheikh')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'united-ashraf-a-sheikh','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-ashraf-a-sheikh') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'united-ashraf-a-sheikh','dghs-24975',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-ashraf-a-sheikh') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-24975');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'united-ms-kabir-jewel','Prof. Dr. M.S. Kabir Jewel','Prof. Dr. M.S. Kabir Jewel','Psychiatry','MBBS, M.Phil (Psychiatry), MD (Psychiatry)','https://beta.uhlbd.com/consultant/prof-dr-ms-kabir-jewel','United Hospital official consultant profile','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. M.S. Kabir Jewel')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'united-ms-kabir-jewel','psychiatry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-ms-kabir-jewel') AND EXISTS (SELECT 1 FROM specialties WHERE id='psychiatry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'united-ms-kabir-jewel','dghs-24975',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-ms-kabir-jewel') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-24975');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'united-polly-ahmed','Dr. Polly Ahmed','Dr. Polly Ahmed','Obstetrics & Gynaecology','MBBS, FCPS','https://beta.uhlbd.com/consultant/polly-ahmed19','United Hospital official consultant profile','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Polly Ahmed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'united-polly-ahmed','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-polly-ahmed') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'united-polly-ahmed','dghs-24975',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-polly-ahmed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-24975');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'united-chowdhury-mohammad-ali','Prof. Dr. Chowdhury Mohammad Ali','Prof. Dr. Chowdhury Mohammad Ali','Dermatology & Venereology','MBBS, DDV (DU)','https://beta.uhlbd.com/consultant/chowdhury-mohammad-ali','United Hospital official consultant profile','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Chowdhury Mohammad Ali')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'united-chowdhury-mohammad-ali','skin' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-chowdhury-mohammad-ali') AND EXISTS (SELECT 1 FROM specialties WHERE id='skin');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'united-chowdhury-mohammad-ali','dghs-24975',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='united-chowdhury-mohammad-ali') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-24975');
