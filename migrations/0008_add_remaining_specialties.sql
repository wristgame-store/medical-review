INSERT OR IGNORE INTO specialties (id,name_bn,name_en,is_active) VALUES
('anesthesiology','অ্যানেস্থেসিওলজি','Anesthesiology',1),
('orthodontics','অর্থোডন্টিক্স','Orthodontics',1),
('molecular-diagnostics','মলিকিউলার ডায়াগনস্টিকস','Molecular Diagnostics',1);
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id)
SELECT id,'anesthesiology' FROM doctors WHERE status='published' AND lower(title_en) LIKE '%anesthesiology%';
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id)
SELECT id,'orthodontics' FROM doctors WHERE status='published' AND lower(title_en) LIKE '%orthodontics%';
INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id)
SELECT id,'molecular-diagnostics' FROM doctors WHERE status='published' AND lower(title_en) LIKE '%molecular%';