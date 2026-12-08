-- First regional doctor-directory expansion: Chattogram Medical College Medicine faculty.
-- Source: official CMC department page. Records stay in draft until DocRating admin review.
-- CMC institutional contact details are taken from its official faculty profile page.
-- No BMDC registration numbers or outpatient schedules are inferred.
INSERT INTO hospitals (
  id, name_bn, name_en, address_en, phone, division_en, area_en,
  source_url, source_checked_at, status
)
VALUES (
  'chittagong-medical-college-hospital',
  'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল',
  'Chittagong Medical College Hospital',
  '57, K B Fazlul Quader Road, Chattogram 4203, Bangladesh',
  '+88 02333350180',
  'Chattogram', 'Chattogram',
  'https://cmc.gov.bd/Departments/Profile/105',
  '2026-12-08', 'published'
)
ON CONFLICT(id) DO UPDATE SET
  name_bn=excluded.name_bn, name_en=excluded.name_en,
  address_en=excluded.address_en, phone=excluded.phone,
  division_en=excluded.division_en, area_en=excluded.area_en,
  source_url=excluded.source_url, source_checked_at=excluded.source_checked_at;

WITH candidates(id, name_bn, name_en, qualifications_en) AS (
  VALUES
    ('cmc-medicine-jashim-uddin', 'ডা. মোহাম্মদ জসিম উদ্দিন', 'Dr. Mohammed Jashim Uddin', 'FCPS'),
    ('cmc-medicine-abdus-sattar', 'ডা. মো. আব্দুস সাত্তার', 'Dr. Md. Abdus Sattar', 'FCPS'),
    ('cmc-medicine-aniruddha-ghose', 'ডা. অনিরুদ্ধ ঘোষ', 'Dr. Aniruddha Ghose', 'FCPS, MD'),
    ('cmc-medicine-rashed-mir-jada', 'ডা. মোহাম্মদ রাশেদ মীর জাদা', 'Dr. Mohammad Rashed Mir Jada', 'FCPS'),
    ('cmc-medicine-abu-shahed-zahed', 'ডা. আবু শাহেদ মুহাম্মদ জাহেদ', 'Dr. Abu Shahed Muhammed Zahed', 'FCPS'),
    ('cmc-medicine-abu-yusuf-chowdhury', 'ডা. মোহাম্মদ আবু ইউসুফ চৌধুরী', 'Dr. Mohammed Abu Yusuf Chowdhury', 'MD'),
    ('cmc-medicine-habib-hassan', 'ডা. মুহাম্মদ হাবিব হাসান', 'Dr. Muhammad Habib Hassan', 'FCPS, MD'),
    ('cmc-medicine-abu-naser-siddique', 'ডা. মোহাম্মদ আবু নাসের সিদ্দিক', 'Dr. Mohammad Abu Naser Siddique', 'FCPS'),
    ('cmc-medicine-abdur-rouf', 'ডা. মো. আব্দুর রউফ', 'Dr. Md. Abdur Rouf', 'FCPS, MD'),
    ('cmc-medicine-mohammad-yunus', 'ডা. মোহাম্মদ ইউনুস', 'Dr. Mohammad Yunus', 'FCPS')
)
INSERT INTO doctors (
  id, name_bn, name_en, title_bn, title_en, qualifications_en,
  status, source_url, source_name, source_checked_at
)
SELECT
  c.id, c.name_bn, c.name_en, 'অধ্যাপক', 'Professor', c.qualifications_en,
  'draft', 'https://www.cmc.gov.bd/Departments/Details/11',
  'Chittagong Medical College — Department of Medicine faculty directory',
  '2026-12-06'
FROM candidates c
WHERE NOT EXISTS (
  SELECT 1 FROM doctors d WHERE lower(d.name_en) = lower(c.name_en)
);

INSERT OR IGNORE INTO doctor_hospitals (
  doctor_id, hospital_id, is_primary, source_url, chamber_details_en
)
SELECT d.id, 'chittagong-medical-college-hospital', 1,
  'https://www.cmc.gov.bd/Departments/Details/11',
  'Listed as faculty in the official Medicine department directory; outpatient schedule not confirmed.'
FROM doctors d
WHERE d.id IN (
  'cmc-medicine-jashim-uddin','cmc-medicine-abdus-sattar',
  'cmc-medicine-aniruddha-ghose','cmc-medicine-rashed-mir-jada',
  'cmc-medicine-abu-shahed-zahed','cmc-medicine-abu-yusuf-chowdhury',
  'cmc-medicine-habib-hassan','cmc-medicine-abu-naser-siddique',
  'cmc-medicine-abdur-rouf','cmc-medicine-mohammad-yunus'
)
AND EXISTS (SELECT 1 FROM hospitals h WHERE h.id='chittagong-medical-college-hospital');

INSERT OR IGNORE INTO doctor_specialties (doctor_id, specialty_id)
SELECT d.id, 'medicine'
FROM doctors d
WHERE d.id IN (
  'cmc-medicine-jashim-uddin','cmc-medicine-abdus-sattar',
  'cmc-medicine-aniruddha-ghose','cmc-medicine-rashed-mir-jada',
  'cmc-medicine-abu-shahed-zahed','cmc-medicine-abu-yusuf-chowdhury',
  'cmc-medicine-habib-hassan','cmc-medicine-abu-naser-siddique',
  'cmc-medicine-abdur-rouf','cmc-medicine-mohammad-yunus'
)
AND EXISTS (SELECT 1 FROM specialties s WHERE s.id='medicine');
