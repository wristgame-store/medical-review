-- Dhaka-only data collection batch: official Dhaka Medical College Hospital department roster.
-- The official page lists names and department designations, but no qualifications or current chamber schedule.
-- Missing qualifications, phone, email, and chamber details are intentionally blank.
-- Source: https://dmch.gov.bd/category/department/ ; checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-syed-zakir-hossain','Dr. Syed Zakir Hossain','Dr. Syed Zakir Hossain',NULL,'https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Syed Zakir Hossain')));
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-syed-zakir-hossain','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-syed-zakir-hossain') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-mostaque-ahmed','Prof. Dr. Md. Mostaque Ahmed','Prof. Dr. Md. Mostaque Ahmed','Ophthalmology','https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Mostaque Ahmed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'dmch-mostaque-ahmed','eye' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-mostaque-ahmed') AND EXISTS (SELECT 1 FROM specialties WHERE id='eye');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-mostaque-ahmed','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-mostaque-ahmed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-musarrat-sultana','Prof. Dr. Musarrat Sultana','Prof. Dr. Musarrat Sultana','Gynaecology & Obstetrics','https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Musarrat Sultana')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'dmch-musarrat-sultana','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-musarrat-sultana') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-musarrat-sultana','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-musarrat-sultana') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-fakir-amirul-islam','Prof. Dr. Fakir Amirul Islam','Prof. Dr. Fakir Amirul Islam','Casualty & Emergency Surgery','https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Fakir Amirul Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'dmch-fakir-amirul-islam','general-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-fakir-amirul-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='general-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-fakir-amirul-islam','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-fakir-amirul-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-uday-kumar-goswami','Dr. Uday Kumar Goswami','Dr. Uday Kumar Goswami','Oral & Maxillofacial Surgery','https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Uday Kumar Goswami')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'dmch-uday-kumar-goswami','dentistry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-uday-kumar-goswami') AND EXISTS (SELECT 1 FROM specialties WHERE id='dentistry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-uday-kumar-goswami','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-uday-kumar-goswami') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'dmch-tahsinul-amin','Prof. Dr. Tahsinul Amin','Prof. Dr. Tahsinul Amin','Neonatology','https://dmch.gov.bd/category/department/','Dhaka Medical College Hospital official department directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Tahsinul Amin')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'dmch-tahsinul-amin','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-tahsinul-amin') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'dmch-tahsinul-amin','dghs-31',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='dmch-tahsinul-amin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-31');
