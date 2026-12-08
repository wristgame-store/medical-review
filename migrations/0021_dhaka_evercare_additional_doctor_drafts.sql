-- Dhaka-only data collection batch: additional Evercare Hospital Dhaka doctors.
-- Source: official hospital directory; one profile per distinct doctor despite repeated specialty cards.
-- Entries remain draft for moderation; missing contact details and chamber schedules are blank.
-- https://www.evercarebd.com/en/dhaka/doctors/all ; checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-fahmida-begum','Dr. Fahmida Begum','Dr. Fahmida Begum','Nephrology','MBBS, MD (Nephrology), Advanced Training in Nephrology (Singapore)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Fahmida Begum')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-fahmida-begum','nephrology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-begum') AND EXISTS (SELECT 1 FROM specialties WHERE id='nephrology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-fahmida-begum','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-begum') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-fahmida-ferdousi','Dr. Fahmida Ferdousi','Dr. Fahmida Ferdousi','Dental & Maxillofacial Surgery','BDS, MS (Oral & Maxillofacial Surgery)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Fahmida Ferdousi')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-fahmida-ferdousi','dentistry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-ferdousi') AND EXISTS (SELECT 1 FROM specialties WHERE id='dentistry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-fahmida-ferdousi','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-ferdousi') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-fahmida-zabeen','Dr. Fahmida Zabeen','Dr. Fahmida Zabeen','Paediatrics','MBBS, MD (Paediatrics)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Fahmida Zabeen')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-fahmida-zabeen','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-zabeen') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-fahmida-zabeen','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-fahmida-zabeen') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-farzana-islam','Dr. Farzana Islam','Dr. Farzana Islam','Child Development Centre','MBBS (DMC), Diploma in Child Health (DU), MCPS (BCPS)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Farzana Islam')));
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-farzana-islam','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-farzana-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-farzana-rahman','Dr. Farzana Rahman','Dr. Farzana Rahman','Psychiatry','MBBS, MD (Psychiatry)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Farzana Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-farzana-rahman','psychiatry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-farzana-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='psychiatry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-farzana-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-farzana-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-farzana-shumy','Dr. Farzana Shumy','Dr. Farzana Shumy','Rheumatology','FCPS (Medicine), MRCP (UK), MD (Rheumatology), FRCP (Edinburgh)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Farzana Shumy')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-farzana-shumy','rheumatology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-farzana-shumy') AND EXISTS (SELECT 1 FROM specialties WHERE id='rheumatology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-farzana-shumy','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-farzana-shumy') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-ferdous-shahriar-sayed','Dr. Ferdous Shahriar Sayed','Dr. Ferdous Shahriar Sayed','Medical Oncology','MBBS, MD (Radiotherapy)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Ferdous Shahriar Sayed')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-ferdous-shahriar-sayed','oncology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-ferdous-shahriar-sayed') AND EXISTS (SELECT 1 FROM specialties WHERE id='oncology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-ferdous-shahriar-sayed','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-ferdous-shahriar-sayed') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-golam-mohiuddin-chowdhury','Prof. (Major Gen.) Dr. Golam Mohiuddin Chowdhury','Prof. (Major Gen.) Dr. Golam Mohiuddin Chowdhury','Dental & Maxillofacial Surgery','BDS, PGD, OSP, FICD, FCPS (Oral & Maxillofacial Surgery)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. (Major Gen.) Dr. Golam Mohiuddin Chowdhury')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-golam-mohiuddin-chowdhury','dentistry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-golam-mohiuddin-chowdhury') AND EXISTS (SELECT 1 FROM specialties WHERE id='dentistry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-golam-mohiuddin-chowdhury','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-golam-mohiuddin-chowdhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-golam-rubby','Dr. Md. Golam Rubby','Dr. Md. Golam Rubby','Orthodontics','BDS, FCPS (Orthodontics & Dentofacial Orthopedics)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Golam Rubby')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-golam-rubby','orthodontics' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-golam-rubby') AND EXISTS (SELECT 1 FROM specialties WHERE id='orthodontics');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-golam-rubby','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-golam-rubby') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-gulshan-ara','Dr. Gulshan Ara','Dr. Gulshan Ara','Obstetrics and Gynaecology','MBBS, MCPS, FCPS, MS (Gynaecology & Obstetrics)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Gulshan Ara')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-gulshan-ara','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-gulshan-ara') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-gulshan-ara','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-gulshan-ara') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-hasib-rahman','Prof. Dr. Hasib Rahman','Prof. Dr. Hasib Rahman','Plastic, Reconstructive & Cosmetic Surgery','MBBS, FCPS (Surgery), MS (Plastic Surgery)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Hasib Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-hasib-rahman','plastic-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-hasib-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='plastic-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-hasib-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-hasib-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-hasina-akhter','Dr. Hasina Akhter','Dr. Hasina Akhter','Anesthesia and Pain Medicine','MBBS, FCPS (Anaesthesia), WFSA Fellowship in Paediatric Anaesthesia','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Hasina Akhter')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-hasina-akhter','anesthesiology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-hasina-akhter') AND EXISTS (SELECT 1 FROM specialties WHERE id='anesthesiology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-hasina-akhter','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-hasina-akhter') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-istiaque-hossain','Prof. Dr. M. Istiaque Hossain','Prof. Dr. M. Istiaque Hossain','Neonatology','MBBS (DMC), DCH (Scotland), MRCP (UK), FRCP (Edinburgh)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. M. Istiaque Hossain')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-istiaque-hossain','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-istiaque-hossain') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-istiaque-hossain','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-istiaque-hossain') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-jasmin-manzoor','Dr. Jasmin Manzoor','Dr. Jasmin Manzoor','Dermatology & Venereology','MBBS, DDSc (UK), MDSc (USA)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Jasmin Manzoor')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-jasmin-manzoor','skin' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-jasmin-manzoor') AND EXISTS (SELECT 1 FROM specialties WHERE id='skin');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-jasmin-manzoor','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-jasmin-manzoor') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-kfm-ayaz','Dr. K.F.M. Ayaz','Dr. K.F.M. Ayaz','Internal Medicine','MBBS, M.Sc., MD (Internal Medicine)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. K.F.M. Ayaz')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-kfm-ayaz','medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kfm-ayaz') AND EXISTS (SELECT 1 FROM specialties WHERE id='medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-kfm-ayaz','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kfm-ayaz') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-kazi-abdullah-arman','Dr. Kazi Abdullah Arman','Dr. Kazi Abdullah Arman','Medical Oncology','MBBS, MD (Medical Oncology), ECMO (ESMO-Certified Medical Oncologist)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Kazi Abdullah Arman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-kazi-abdullah-arman','oncology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-abdullah-arman') AND EXISTS (SELECT 1 FROM specialties WHERE id='oncology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-kazi-abdullah-arman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-abdullah-arman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-kazi-atiqur-rahman','Dr. Kazi Atiqur Rahman','Dr. Kazi Atiqur Rahman','Cardiology','MBBS, MD (Cardiology), MD (USA), MRCP (UK), FRCP (Edinburgh)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Kazi Atiqur Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-kazi-atiqur-rahman','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-atiqur-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-kazi-atiqur-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-atiqur-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-kazi-hasinur-rahman','Prof. Dr. Kazi Hasinur Rahman','Prof. Dr. Kazi Hasinur Rahman','Dental & Maxillofacial Surgery','BDS, MS (Prosthodontics)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Kazi Hasinur Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-kazi-hasinur-rahman','dentistry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-hasinur-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='dentistry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-kazi-hasinur-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-kazi-hasinur-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-khandker-mahbubar-rahman','Dr. Khandker Mahbubar Rahman','Dr. Khandker Mahbubar Rahman','Neurology','MBBS, MD (Neurology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Khandker Mahbubar Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-khandker-mahbubar-rahman','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-khandker-mahbubar-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-khandker-mahbubar-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-khandker-mahbubar-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-iqbal-murshed-kabir','Dr. Iqbal Murshed Kabir','Dr. Iqbal Murshed Kabir','Gastroenterology & Hepatology','MBBS (DMC), FCPS (Medicine), MD (Gastroenterology), FRCP (Glasgow, UK)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Iqbal Murshed Kabir')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-iqbal-murshed-kabir','gastro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-iqbal-murshed-kabir') AND EXISTS (SELECT 1 FROM specialties WHERE id='gastro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-iqbal-murshed-kabir','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-iqbal-murshed-kabir') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
