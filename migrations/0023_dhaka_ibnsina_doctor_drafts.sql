-- Dhaka-only data collection batch: Ibn Sina Trust official department-wise doctor directory.
-- Only doctors whose listed affiliation is Ibn Sina Specialized Hospital, Dhanmondi or
-- Ibn Sina Medical College Hospital, Kallyanpur are linked here. Diagnostic-centre-only
-- affiliations are held back until their facility records are separately verified.
-- Qualifications and personal contact details are left blank when not shown in the source.
-- Source: https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php ; checked 2026-12-08.
PRAGMA foreign_keys = ON;

INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-moinul-hoque-sarkar','Prof. Dr. Moinul Hoque Sarkar','Prof. Dr. Moinul Hoque Sarkar','Neuro & Spine Surgery','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Moinul Hoque Sarkar')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-moinul-hoque-sarkar','neurosurgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-moinul-hoque-sarkar') AND EXISTS (SELECT 1 FROM specialties WHERE id='neurosurgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-moinul-hoque-sarkar','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-moinul-hoque-sarkar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-md-abu-salim','Prof. Dr. Md. Abu Salim','Prof. Dr. Md. Abu Salim','Cardiology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Abu Salim')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-md-abu-salim','cardio' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-abu-salim') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardio');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-md-abu-salim','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-abu-salim') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-mahfuza-akhtar','Assoc. Prof. Dr. Mahfuza Akhtar','Assoc. Prof. Dr. Mahfuza Akhtar','Gastroenterology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Assoc. Prof. Dr. Mahfuza Akhtar')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-mahfuza-akhtar','gastro' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-mahfuza-akhtar') AND EXISTS (SELECT 1 FROM specialties WHERE id='gastro');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-mahfuza-akhtar','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-mahfuza-akhtar') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-naima-siddiqa','Dr. Naima Siddiqa','Dr. Naima Siddiqa','Dental','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Naima Siddiqa')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-naima-siddiqa','dentistry' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-naima-siddiqa') AND EXISTS (SELECT 1 FROM specialties WHERE id='dentistry');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-naima-siddiqa','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-naima-siddiqa') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-saidul-islam','Prof. Dr. Saidul Islam','Prof. Dr. Saidul Islam','Orthopaedics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Saidul Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-saidul-islam','ortho' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-saidul-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='ortho');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-saidul-islam','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-saidul-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-abdullah-muhammad-taher','Dr. Abdullah Muhammad Taher','Dr. Abdullah Muhammad Taher','Nephrology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Abdullah Muhammad Taher')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-abdullah-muhammad-taher','nephrology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-abdullah-muhammad-taher') AND EXISTS (SELECT 1 FROM specialties WHERE id='nephrology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-abdullah-muhammad-taher','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-abdullah-muhammad-taher') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-md-maruful-islam','Prof. Dr. Md. Maruful Islam','Prof. Dr. Md. Maruful Islam','Plastic & Cosmetic Surgery','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Md. Maruful Islam')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-md-maruful-islam','plastic-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-maruful-islam') AND EXISTS (SELECT 1 FROM specialties WHERE id='plastic-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-md-maruful-islam','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-maruful-islam') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-kohinoor-begum','Professor Dr. Kohinoor Begum','Professor Dr. Kohinoor Begum','Gynaecology & Obstetrics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Professor Dr. Kohinoor Begum')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-kohinoor-begum','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-kohinoor-begum') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-kohinoor-begum','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-kohinoor-begum') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-ma-matin','Prof. Dr. M. A. Matin','Prof. Dr. M. A. Matin','Paediatrics & Neonatology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. M. A. Matin')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-ma-matin','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-ma-matin') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-ma-matin','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-ma-matin') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-jannatul-sharmin-joarder','Dr. Jannatul Sharmin Joarder','Dr. Jannatul Sharmin Joarder','Dermatology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Jannatul Sharmin Joarder')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-jannatul-sharmin-joarder','skin' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-jannatul-sharmin-joarder') AND EXISTS (SELECT 1 FROM specialties WHERE id='skin');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-jannatul-sharmin-joarder','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-jannatul-sharmin-joarder') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-md-abul-kashem','Dr. Md. Abul Kashem','Dr. Md. Abul Kashem','Cardiac Surgery','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Md. Abul Kashem')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-md-abul-kashem','cardiac-surgery' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-abul-kashem') AND EXISTS (SELECT 1 FROM specialties WHERE id='cardiac-surgery');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-md-abul-kashem','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-md-abul-kashem') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-salimuzzaman','Prof. Dr. Salimuzzaman','Prof. Dr. Salimuzzaman','Paediatrics & Neonatology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Salimuzzaman')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-salimuzzaman','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-salimuzzaman') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-salimuzzaman','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-salimuzzaman') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-chowdhury-shamima-sultana','Dr. Chowdhury Shamima Sultana','Dr. Chowdhury Shamima Sultana','Gynaecological Oncology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Chowdhury Shamima Sultana')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-chowdhury-shamima-sultana','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-chowdhury-shamima-sultana') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-chowdhury-shamima-sultana','dghs-30145',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-chowdhury-shamima-sultana') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-30145');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-sharmeen-mahmood','Dr. Sharmeen Mahmood','Dr. Sharmeen Mahmood','Gynaecology & Obstetrics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Sharmeen Mahmood')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-sharmeen-mahmood','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-sharmeen-mahmood') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-sharmeen-mahmood','dghs-21351',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-sharmeen-mahmood') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-21351');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-noor-mohammad','Prof. Dr. Noor Mohammad','Prof. Dr. Noor Mohammad','Orthopaedics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Prof. Dr. Noor Mohammad')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-noor-mohammad','ortho' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-noor-mohammad') AND EXISTS (SELECT 1 FROM specialties WHERE id='ortho');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-noor-mohammad','dghs-21351',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-noor-mohammad') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-21351');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-zinat-ara-sarker','Dr. Zinat Ara Sarker','Dr. Zinat Ara Sarker','Paediatrics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Zinat Ara Sarker')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-zinat-ara-sarker','child' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-zinat-ara-sarker') AND EXISTS (SELECT 1 FROM specialties WHERE id='child');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-zinat-ara-sarker','dghs-21351',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-zinat-ara-sarker') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-21351');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-saif-bin-mizan','Dr. Saif Bin Mizan','Dr. Saif Bin Mizan','Nephrology','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Saif Bin Mizan')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-saif-bin-mizan','nephrology' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-saif-bin-mizan') AND EXISTS (SELECT 1 FROM specialties WHERE id='nephrology');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-saif-bin-mizan','dghs-21351',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-saif-bin-mizan') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-21351');
INSERT INTO doctors (id,name_bn,name_en,title_en,source_url,source_name,source_checked_at,status)
SELECT 'ibnsina-syeda-meherunnesa','Dr. Syeda Meherunnesa','Dr. Syeda Meherunnesa','Gynaecology & Obstetrics','https://www.ibnsinatrust.com/index.php/install/view_departmentwiseDoctor.php','Ibn Sina Trust official doctor directory','2026-12-08','draft'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_en))=lower(trim('Dr. Syeda Meherunnesa')));
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) SELECT 'ibnsina-syeda-meherunnesa','gyne' WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-syeda-meherunnesa') AND EXISTS (SELECT 1 FROM specialties WHERE id='gyne');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,is_primary) SELECT 'ibnsina-syeda-meherunnesa','dghs-21351',1 WHERE EXISTS (SELECT 1 FROM doctors WHERE id='ibnsina-syeda-meherunnesa') AND EXISTS (SELECT 1 FROM hospitals WHERE id='dghs-21351');
