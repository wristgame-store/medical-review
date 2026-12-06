-- Third regional doctor-directory expansion: Rajshahi Medical College Department of Medicine.
-- Source: official RMC Medicine faculty roster (designation and department).
-- Degrees/qualifications are not inferred from designation; records remain draft for admin review.
WITH candidates(id, name_en, title_bn, title_en) AS (
  VALUES
    ('rmc-med-tarik', 'Prof. Dr. Mohammad Hasan Tarik', 'অধ্যাপক', 'Professor & Head'),
    ('rmc-med-zahirul-haque', 'Prof. Dr. Md. Zahirul Haque', 'অধ্যাপক', 'Professor'),
    ('rmc-med-akhtarul-islam', 'Dr. Md. Akhtarul Islam', 'অধ্যাপক', 'Professor'),
    ('rmc-med-nazmul-huda', 'Prof. Dr. Md. Nazmul Huda', 'অধ্যাপক', 'Professor'),
    ('rmc-med-azizul-haque', 'Prof. Dr. Md. Azizul Haque', 'অধ্যাপক', 'Professor'),
    ('rmc-med-syed-mahbub-alam', 'Dr. Syed Mahbub Alam', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('rmc-med-abdullah-al-mamun', 'Dr. Sk. Md. Abdullah Al Mamun', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('rmc-med-prabir-mohan-basak', 'Dr. Prabir Mohan Basak', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('rmc-med-towfiqul-islam', 'Dr. Md. Towfiqul Islam', 'সহযোগী অধ্যাপক', 'Associate Professor'),
    ('rmc-med-ashoke-sarker', 'Dr. Ashoke Sarker', 'সহযোগী অধ্যাপক', 'Associate Professor')
)
INSERT INTO doctors (
  id, name_bn, name_en, title_bn, title_en, status,
  source_url, source_name, source_checked_at
)
SELECT
  c.id, c.name_en, c.name_en, c.title_bn, c.title_en, 'draft',
  'https://rmc.edu.bd/department/clinical/medicine/',
  'Rajshahi Medical College — Department of Medicine, Faculty Members',
  '2026-12-06'
FROM candidates c
WHERE NOT EXISTS (
  SELECT 1 FROM doctors d WHERE lower(d.name_en) = lower(c.name_en)
);

INSERT OR IGNORE INTO doctor_hospitals (
  doctor_id, hospital_id, is_primary, source_url, chamber_details_en
)
SELECT d.id, 'dghs-1554', 1,
  'https://rmc.edu.bd/department/clinical/medicine/',
  'Listed in the official Department of Medicine faculty roster; private chamber details not confirmed.'
FROM doctors d
WHERE d.id IN (
  'rmc-med-tarik','rmc-med-zahirul-haque','rmc-med-akhtarul-islam',
  'rmc-med-nazmul-huda','rmc-med-azizul-haque','rmc-med-syed-mahbub-alam',
  'rmc-med-abdullah-al-mamun','rmc-med-prabir-mohan-basak',
  'rmc-med-towfiqul-islam','rmc-med-ashoke-sarker'
)
AND EXISTS (SELECT 1 FROM hospitals h WHERE h.id='dghs-1554');

INSERT OR IGNORE INTO doctor_specialties (doctor_id, specialty_id)
SELECT d.id, 'medicine'
FROM doctors d
WHERE d.id IN (
  'rmc-med-tarik','rmc-med-zahirul-haque','rmc-med-akhtarul-islam',
  'rmc-med-nazmul-huda','rmc-med-azizul-haque','rmc-med-syed-mahbub-alam',
  'rmc-med-abdullah-al-mamun','rmc-med-prabir-mohan-basak',
  'rmc-med-towfiqul-islam','rmc-med-ashoke-sarker'
)
AND EXISTS (SELECT 1 FROM specialties s WHERE s.id='medicine');
