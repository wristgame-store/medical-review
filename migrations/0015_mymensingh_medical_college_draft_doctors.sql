-- Second regional doctor-directory expansion: Mymensingh Medical College Medicine faculty.
-- Source: official college faculty directory. Records stay in draft until DocRating admin review.
-- The source page does not publish qualifications for these selected names; none are inferred.
WITH candidates(id, name_bn, name_en, title_bn, title_en) AS (
  VALUES
    ('mmc-medicine-khurshed-alam', 'অধ্যাপক ডা. মোহাম্মদ খুরশেদ আলম', 'Prof. Dr. Mohammad Khurshed Alam', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-golam-rahman-bhuiyan', 'অধ্যাপক ডা. গোলাম রহমান ভূঁইয়া', 'Prof. Dr. Golam Rahman Bhuiyan', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-amdad-ullah-khan', 'অধ্যাপক ডা. মোহাম্মদ আমদাদ উল্লাহ খান', 'Prof. Dr. Mohammed Amdad Ullah Khan', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-abdur-rouf', 'অধ্যাপক ডা. মোহাম্মদ আব্দুর রউফ', 'Prof. Dr. Mohammad Abdur Rouf', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-zaynal-abedin', 'অধ্যাপক ডা. মোহাম্মদ জয়নাল আবেদীন', 'Prof. Dr. Mohammad Zaynal Abedin', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-tridip-kanti-barman', 'অধ্যাপক ডা. ত্রিদীপ কান্তি বর্মন', 'Prof. Dr. Tridip Kanti Barman', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-foysal-ahamed', 'অধ্যাপক ডা. ফয়সাল আহমেদ', 'Professor Dr. Foysal Ahamed', 'অধ্যাপক', 'Professor'),
    ('mmc-medicine-shafiqullah-akbar', 'ডা. মোহাম্মদ শফিউল্লাহ আকবর', 'Dr. Mohammad Shafiqullah Akbar', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('mmc-medicine-muhammad-shahidullah', 'ডা. মুহাম্মদ শহীদুল্লাহ', 'Dr. Muhammad Shahidullah', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('mmc-medicine-shaha-ashrafozzaman', 'ডা. শাহা মো. আশরাফুজ্জামান', 'Dr. Shaha Md. Ashrafozzaman', 'সহযোগী অধ্যাপক', 'Associate Professor')
)
INSERT INTO doctors (
  id, name_bn, name_en, title_bn, title_en, status, source_url, source_name, source_checked_at
)
SELECT
  c.id, c.name_bn, c.name_en, c.title_bn, c.title_en, 'draft',
  'https://www.mmc.gov.bd/Administration/FacultyMembers',
  'Mymensingh Medical College — Faculty Members directory',
  '2026-12-06'
FROM candidates c
WHERE NOT EXISTS (
  SELECT 1 FROM doctors d WHERE lower(d.name_en) = lower(c.name_en)
);

INSERT OR IGNORE INTO doctor_hospitals (
  doctor_id, hospital_id, is_primary, source_url, chamber_details_en
)
SELECT d.id, 'dghs-392', 1,
  'https://www.mmc.gov.bd/Administration/FacultyMembers',
  'Listed as faculty in the official Medicine department directory; outpatient schedule not confirmed.'
FROM doctors d
WHERE d.id IN (
  'mmc-medicine-khurshed-alam','mmc-medicine-golam-rahman-bhuiyan',
  'mmc-medicine-amdad-ullah-khan','mmc-medicine-abdur-rouf',
  'mmc-medicine-zaynal-abedin','mmc-medicine-tridip-kanti-barman',
  'mmc-medicine-foysal-ahamed','mmc-medicine-shafiqullah-akbar',
  'mmc-medicine-muhammad-shahidullah','mmc-medicine-shaha-ashrafozzaman'
)
AND EXISTS (SELECT 1 FROM hospitals h WHERE h.id='dghs-392');

INSERT OR IGNORE INTO doctor_specialties (doctor_id, specialty_id)
SELECT d.id, 'medicine'
FROM doctors d
WHERE d.id IN (
  'mmc-medicine-khurshed-alam','mmc-medicine-golam-rahman-bhuiyan',
  'mmc-medicine-amdad-ullah-khan','mmc-medicine-abdur-rouf',
  'mmc-medicine-zaynal-abedin','mmc-medicine-tridip-kanti-barman',
  'mmc-medicine-foysal-ahamed','mmc-medicine-shafiqullah-akbar',
  'mmc-medicine-muhammad-shahidullah','mmc-medicine-shaha-ashrafozzaman'
)
AND EXISTS (SELECT 1 FROM specialties s WHERE s.id='medicine');
