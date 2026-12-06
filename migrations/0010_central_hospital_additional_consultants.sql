INSERT INTO doctors (id,name_bn,name_en,title_bn,title_en,qualifications_en,source_url,source_name,source_checked_at,status) VALUES
('central-hr-harun','Major General Dr. H. R. Harun (Retd.)','Major General Dr. H. R. Harun (Retd.)','ইউরোলজি','Urology',NULL,'https://centralhospitalltdbd.com/consultants/','Central Hospital Limited','2026-12-06','published'),
('central-mahfuza-chaiti','Dr. Mahfuza Mahmud Chaiti','Dr. Mahfuza Mahmud Chaiti','রেডিওলজি ও ইমেজিং','Radiology and Imaging','MBBS, MPhil, MD (Radiology and Imaging)','https://centralhospitalltdbd.com/consultants/','Central Hospital Limited','2026-12-06','published'),
('central-shahana-afroz','Prof. Dr. Shahana Afroz','Prof. Dr. Shahana Afroz','নিউক্লিয়ার মেডিসিন','Nuclear Medicine and Ultrasound Imaging','MBBS, MSc, MD, PhD','https://centralhospitalltdbd.com/consultants/','Central Hospital Limited','2026-12-06','published');
INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,source_url) VALUES
('central-hr-harun','central-hospital','https://centralhospitalltdbd.com/consultants/'),
('central-mahfuza-chaiti','central-hospital','https://centralhospitalltdbd.com/consultants/'),
('central-shahana-afroz','central-hospital','https://centralhospitalltdbd.com/consultants/');
INSERT OR IGNORE INTO specialties (id,name_bn,name_en,is_active) VALUES ('nuclear-medicine','নিউক্লিয়ার মেডিসিন','Nuclear Medicine',1);
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) VALUES
('central-hr-harun','urology'),
('central-mahfuza-chaiti','radiology'),
('central-shahana-afroz','nuclear-medicine');