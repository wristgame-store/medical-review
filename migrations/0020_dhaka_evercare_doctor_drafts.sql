-- Dhaka-only data collection batch: Evercare Hospital Dhaka official doctor directory.
-- Doctor names, qualifications, and specialties are copied from the hospital's own directory.
-- Repeated specialty cards are collapsed to one doctor profile. Entries remain draft for review.
-- Direct personal phone numbers, emails, schedules, and chamber hours are not copied.
-- Source: https://www.evercarebd.com/en/dhaka/doctors/all ; checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-afm-ekramuddaula','Dr. A F M Ekramuddaula','Dr. A F M Ekramuddaula','ENT','MBBS, FCPS (ENT), MS (Otolaryngology), FRCS (Glasgow)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. A F M Ekramuddaula')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-afm-ekramuddaula','ent' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-afm-ekramuddaula') AND EXISTS (SELECT 1 FROM specialties WHERE id='ent');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-afm-ekramuddaula','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-afm-ekramuddaula') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-atm-zulfiqur-rahman','Dr. A. T. M. Zulfiqur Rahman','Dr. A. T. M. Zulfiqur Rahman','Orthopaedics','MBBS, MS (Orthopaedics), Diploma (Orthopaedics), Fellow Arthroplasty','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. A. T. M. Zulfiqur Rahman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-atm-zulfiqur-rahman','ortho' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-atm-zulfiqur-rahman') AND EXISTS (SELECT 1 FROM specialties WHERE id='ortho');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-atm-zulfiqur-rahman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-atm-zulfiqur-rahman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-aqm-reza','Dr. A.Q.M. Reza','Dr. A.Q.M. Reza','Cardiology','MBBS, MD (Cardiology), FACC (USA), FRCP (Glasgow)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. A.Q.M. Reza')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-aqm-reza','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aqm-reza') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-aqm-reza','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aqm-reza') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abdul-kader-shaikh','Prof. Dr. Abdul Kader Shaikh','Prof. Dr. Abdul Kader Shaikh','Neurology','MBBS, FCPS (Internal Medicine), MD (Neurology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Abdul Kader Shaikh')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abdul-kader-shaikh','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-kader-shaikh') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abdul-kader-shaikh','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-kader-shaikh') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abdul-karim-mithu','Prof. Dr. Md. Abdul Karim (Mithu)','Prof. Dr. Md. Abdul Karim (Mithu)','ENT','MBBS, BCS (Health), DLO, FCPS (ENT), FACS','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Abdul Karim (Mithu)')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abdul-karim-mithu','ent' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-karim-mithu') AND EXISTS (SELECT 1 FROM specialties WHERE id='ent');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abdul-karim-mithu','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-karim-mithu') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abdul-mannan-sarker','Prof. Dr. Abdul Mannan Sarker','Prof. Dr. Abdul Mannan Sarker','Diabetology & Endocrinology','MBBS, DEM (DU), MD (Endocrinology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Abdul Mannan Sarker')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abdul-mannan-sarker','endocrinology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-mannan-sarker') AND EXISTS (SELECT 1 FROM specialties WHERE id='endocrinology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abdul-mannan-sarker','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abdul-mannan-sarker') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abu-jafar-saleh','Dr. Abu Jafar Mohammed Saleh','Dr. Abu Jafar Mohammed Saleh','Hematology','MBBS, FCPS (Hematology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Abu Jafar Mohammed Saleh')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abu-jafar-saleh','hematology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-jafar-saleh') AND EXISTS (SELECT 1 FROM specialties WHERE id='hematology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abu-jafar-saleh','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-jafar-saleh') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abu-naser-badruddoza','Dr. Abu Naser Muhammad Badruddoza','Dr. Abu Naser Muhammad Badruddoza','Anesthesia and Pain Medicine','MBBS, FCPS (Anaesthesia)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Abu Naser Muhammad Badruddoza')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abu-naser-badruddoza','anesthesiology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-naser-badruddoza') AND EXISTS (SELECT 1 FROM specialties WHERE id='anesthesiology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abu-naser-badruddoza','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-naser-badruddoza') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-abu-sayeed-iqbal','Dr. Abu Sayeed Mohammad Iqbal','Dr. Abu Sayeed Mohammad Iqbal','Paediatrics','MBBS, FCPS, MD','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Abu Sayeed Mohammad Iqbal')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-abu-sayeed-iqbal','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-sayeed-iqbal') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-abu-sayeed-iqbal','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-abu-sayeed-iqbal') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-ahmed-khaled','Dr. Ahmed Khaled','Dr. Ahmed Khaled','Lab Medicine','MBBS, PhD, MD','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Ahmed Khaled')));
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-ahmed-khaled','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-ahmed-khaled') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-ahsanul-haq-amin','Dr. Ahsanul Haq Amin','Dr. Ahsanul Haq Amin','Diabetology & Endocrinology','MBBS, MD (Endocrinology & Metabolism)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Ahsanul Haq Amin')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-ahsanul-haq-amin','endocrinology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-ahsanul-haq-amin') AND EXISTS (SELECT 1 FROM specialties WHERE id='endocrinology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-ahsanul-haq-amin','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-ahsanul-haq-amin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-aliuzzaman-joarder','Dr. Md. Aliuzzaman Joarder','Dr. Md. Aliuzzaman Joarder','Neurosurgery','MBBS, MS (Neurosurgery)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Aliuzzaman Joarder')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-aliuzzaman-joarder','neurosurgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aliuzzaman-joarder') AND EXISTS (SELECT 1 FROM specialties WHERE id='neurosurgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-aliuzzaman-joarder','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aliuzzaman-joarder') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-aminul-islam','Prof. (Col.) Dr. Md. Aminul Islam','Prof. (Col.) Dr. Md. Aminul Islam','Neurosurgery','MBBS, MS (Neurosurgery)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. (Col.) Dr. Md. Aminul Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-aminul-islam','neurosurgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aminul-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='neurosurgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-aminul-islam','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-aminul-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-anita-marium-islam','Dr. Anita Marium Islam','Dr. Anita Marium Islam','Internal Medicine','MBBS, FCPS (Internal Medicine), CCD','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Anita Marium Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-anita-marium-islam','medicine' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-anita-marium-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='medicine');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-anita-marium-islam','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-anita-marium-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-anwar-israil','Prof. Dr. Anwar Israil','Prof. Dr. Anwar Israil','Neurology','MBBS, MD (Neurology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Anwar Israil')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-anwar-israil','neuro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-anwar-israil') AND EXISTS (SELECT 1 FROM specialties WHERE id='neuro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-anwar-israil','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-anwar-israil') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-arman-reza-chowdhury','Dr. Arman Reza Chowdhury','Dr. Arman Reza Chowdhury','Radiation Oncology','MBBS, FCPS (Radiotherapy)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Arman Reza Chowdhury')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-arman-reza-chowdhury','oncology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-arman-reza-chowdhury') AND EXISTS (SELECT 1 FROM specialties WHERE id='oncology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-arman-reza-chowdhury','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-arman-reza-chowdhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-md-atahar-ali','Prof. Dr. Md. Atahar Ali','Prof. Dr. Md. Atahar Ali','Cardiology','MBBS, FCPS (Internal Medicine), MD (Cardiology)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Atahar Ali')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-md-atahar-ali','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-md-atahar-ali') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-md-atahar-ali','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-md-atahar-ali') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-md-atiar-rahaman','Dr. Md Atiar Rahaman','Dr. Md Atiar Rahaman','Orthopaedics','MBBS (DMC), MS (Orthopaedics)','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md Atiar Rahaman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-md-atiar-rahaman','ortho' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-md-atiar-rahaman') AND EXISTS (SELECT 1 FROM specialties WHERE id='ortho');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-md-atiar-rahaman','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-md-atiar-rahaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,source_checked_at,status)
SELECT 'evercare-atm-mowladad-chowdhury','Prof. ATM Mowladad Chowdhury','Prof. ATM Mowladad Chowdhury','Urology','MBBS, MS (Urology), FCPS (Surgery), MRCS, MRCPS, FACS','https://www.evercarebd.com/en/dhaka/doctors/all','Evercare Hospital Dhaka official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. ATM Mowladad Chowdhury')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'evercare-atm-mowladad-chowdhury','urology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-atm-mowladad-chowdhury') AND EXISTS (SELECT 1 FROM specialties WHERE id='urology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'evercare-atm-mowladad-chowdhury','dghs-28832',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='evercare-atm-mowladad-chowdhury') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-28832');
