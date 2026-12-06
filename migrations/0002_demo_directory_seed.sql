-- Fictional demo directory records only. Replace with verified listings before public launch.
INSERT OR IGNORE INTO specialties (id,name_bn,name_en) VALUES
('cardio','হৃদরোগ','Cardiology'),
('gyne','গাইনি ও প্রসূতি','Gynecology & Obstetrics'),
('child','শিশুরোগ','Pediatrics'),
('skin','চর্মরোগ','Dermatology'),
('medicine','মেডিসিন','Medicine'),
('neuro','স্নায়ুরোগ','Neurology'),
('ortho','অর্থোপেডিক্স','Orthopedics'),
('eye','চক্ষুরোগ','Ophthalmology');

INSERT OR IGNORE INTO hospitals (id,name_bn,name_en,address_bn,address_en,area_bn,area_en,is_featured,status) VALUES
('central','সেন্ট্রাল কেয়ার হাসপাতাল','Central Care Hospital','১২, গুলশান এভিনিউ, ঢাকা','12, Gulshan Avenue, Dhaka','গুলশান, ঢাকা','Gulshan, Dhaka',1,'published'),
('city','সিটি মেডিকেল হাসপাতাল','City Medical Hospital','২৪, উত্তরা, ঢাকা','24, Uttara, Dhaka','উত্তরা, ঢাকা','Uttara, Dhaka',1,'published'),
('greenlife','গ্রিনলাইফ হার্ট সেন্টার','Greenlife Heart Centre','৩২, ধানমন্ডি, ঢাকা','32, Dhanmondi, Dhaka','ধানমন্ডি, ঢাকা','Dhanmondi, Dhaka',1,'published');

INSERT OR IGNORE INTO doctors (id,name_bn,name_en,title_bn,title_en,qualifications_bn,qualifications_en,is_featured,status) VALUES
('sadia','ডা. সাদিয়া রহমান','Dr. Sadia Rahman','হৃদরোগ বিশেষজ্ঞ','Cardiologist','এমবিবিএস, এমডি (কার্ডিওলজি)','MBBS, MD (Cardiology)',1,'published'),
('arif','ডা. আরিফ হাসান','Dr. Arif Hasan','মেডিসিন বিশেষজ্ঞ','Internal Medicine Specialist','এমবিবিএস, এফসিপিএস (মেডিসিন)','MBBS, FCPS (Medicine)',0,'published'),
('nusrat','ডা. নুসরাত জাহান','Dr. Nusrat Jahan','স্ত্রীরোগ ও প্রসূতি বিশেষজ্ঞ','Gynecology & Obstetrics Specialist','এমবিবিএস, এমএস (গাইনি)','MBBS, MS (Gynecology)',1,'published'),
('fahim','ডা. ফাহিম আহমেদ','Dr. Fahim Ahmed','শিশুরোগ বিশেষজ্ঞ','Pediatrician','এমবিবিএস, এমডি (শিশুরোগ)','MBBS, MD (Pediatrics)',0,'published');

INSERT OR IGNORE INTO doctor_hospitals (doctor_id,hospital_id,area_bn,area_en,is_primary) VALUES
('sadia','greenlife','ধানমন্ডি, ঢাকা','Dhanmondi, Dhaka',1),
('arif','central','গুলশান, ঢাকা','Gulshan, Dhaka',1),
('nusrat','city','উত্তরা, ঢাকা','Uttara, Dhaka',1),
('fahim','central','ধানমন্ডি, ঢাকা','Dhanmondi, Dhaka',1);

INSERT OR IGNORE INTO doctor_specialties (doctor_id,specialty_id) VALUES
('sadia','cardio'),('arif','medicine'),('nusrat','gyne'),('fahim','child');

INSERT OR IGNORE INTO site_settings (key,value) VALUES
('data_mode','demo'),
('demo_notice','Doctor and hospital profiles are fictional sample records, not verified real-world listings.');