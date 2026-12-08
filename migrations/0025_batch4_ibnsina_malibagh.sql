-- Add the provider-owned Malibagh branch listing with the required Bengali display name.
INSERT OR IGNORE INTO hospitals
(id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES
('batch4-ibnsina-malibagh','ইবনে সিনা ডায়াগনস্টিক এন্ড কনসালটেশন সেন্টার, মালিবাগ','Ibn Sina Diagnostic & Consultation Center, Malibagh','House #479, DIT Road, near Malibagh Rail Gate, Malibagh, Dhaka-1217','মালিবাগ','Malibagh','0961 000 9611; 02-58315770','ibnsinamalibagh@gmail.com','https://ibnsinatrust.com/contact.php/contact.php','Diagnostic & Consultation Centre','Dhaka','Dhaka','https://ibnsinatrust.com/contact.php/contact.php','2026-12-08','published');
