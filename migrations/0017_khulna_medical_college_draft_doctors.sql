-- Khulna Medical College faculty records from official college publications.
-- 2023 journal affiliations are historical snapshots, not confirmation of current employment.
-- The 2026-27 official procurement plan identifies the Pathology department head.
-- All records remain draft for admin verification; no private chamber/phone/qualification data is inferred.
WITH candidates(id, name_en, title_bn, title_en, specialty_id, source_url, source_name) AS (
  VALUES
    ('kmc-tarikul-islam', 'Md. Tarikul Islam', 'সহযোগী অধ্যাপক', 'Associate Professor (2023 publication)', 'plastic-surgery',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), faculty affiliation in article'),
    ('kmc-srabonti-ghosh', 'Srabonti Ghosh', 'প্রভাষক', 'Lecturer (2023 publication)', 'microbiology',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-din-ul-islam', 'Md. Din-Ul Islam', 'অধ্যাপক', 'Professor & Head (2023 publication)', 'microbiology',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-shahanaz-pervin', 'Shahanaz Pervin', 'সহযোগী অধ্যাপক', 'Associate Professor (2023 publication)', 'microbiology',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-rana-kumar-biswas', 'Rana Kumar Biswas', 'সহকারী অধ্যাপক', 'Assistant Professor (2023 publication)', 'gastro',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-sm-tushar-alom', 'S.M. Tushar Alom', 'সহকারী অধ্যাপক', 'Assistant Professor (2023 publication)', 'microbiology',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-mijanur-rahman-sardar', 'Md. Mijanur Rahman Sardar', 'সহযোগী অধ্যাপক (চলতি দায়িত্ব)', 'Associate Professor (C.C.) (2023 publication)', NULL,
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-joyanta-kumar-das', 'Joyanta Kumar Das', 'সহকারী অধ্যাপক', 'Assistant Professor (2023 publication)', 'gyne',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-md-showkat-ali', 'Md. Showkat Ali', 'সহকারী অধ্যাপক', 'Assistant Professor (2023 publication)', 'child',
      'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf',
      'Journal of Khulna Medical College, Vol. 2 No. 1 (April 2023), article author affiliation'),
    ('kmc-mahabubur-roshed', 'Dr Md. Mahabubur Roshed', 'অধ্যাপক', 'Professor & Head of Pathology (2026 official document)', 'pathology',
      'https://kmc.gov.bd/core/storage/app/public/media/NX2WteXjMozRsp56abtYIjlMBl999AHS478uU90o.pdf',
      'Khulna Medical College, Annual Procurement Plan 2026-27, signed department-head identification')
)
INSERT INTO doctors (
  id, name_bn, name_en, title_bn, title_en, status,
  source_url, source_name, source_checked_at
)
SELECT
  c.id, c.name_en, c.name_en, c.title_bn, c.title_en, 'draft',
  c.source_url, c.source_name, '2026-12-06'
FROM candidates c
WHERE NOT EXISTS (
  SELECT 1 FROM doctors d WHERE lower(d.name_en) = lower(c.name_en)
);

INSERT OR IGNORE INTO doctor_hospitals (
  doctor_id, hospital_id, is_primary, source_url, chamber_details_en
)
SELECT d.id, 'dghs-1800', 1,
  CASE WHEN d.id='kmc-mahabubur-roshed'
    THEN 'https://kmc.gov.bd/core/storage/app/public/media/NX2WteXjMozRsp56abtYIjlMBl999AHS478uU90o.pdf'
    ELSE 'https://kmc.gov.bd/wp-content/uploads/2024/08/Jounal-Vol-02-No-01-.pdf'
  END,
  'Historical official college affiliation or department-head identification; current posting and chamber schedule require admin verification.'
FROM doctors d
WHERE d.id IN (
  'kmc-tarikul-islam','kmc-srabonti-ghosh','kmc-din-ul-islam',
  'kmc-shahanaz-pervin','kmc-rana-kumar-biswas','kmc-sm-tushar-alom',
  'kmc-mijanur-rahman-sardar','kmc-joyanta-kumar-das',
  'kmc-md-showkat-ali','kmc-mahabubur-roshed'
)
AND EXISTS (SELECT 1 FROM hospitals h WHERE h.id='dghs-1800');

WITH rel(doctor_id, specialty_id) AS (
  VALUES
    ('kmc-tarikul-islam', 'plastic-surgery'),
    ('kmc-srabonti-ghosh', 'microbiology'),
    ('kmc-din-ul-islam', 'microbiology'),
    ('kmc-shahanaz-pervin', 'microbiology'),
    ('kmc-rana-kumar-biswas', 'gastro'),
    ('kmc-sm-tushar-alom', 'microbiology'),
    ('kmc-joyanta-kumar-das', 'gyne'),
    ('kmc-md-showkat-ali', 'child'),
    ('kmc-mahabubur-roshed', 'pathology')
)
INSERT OR IGNORE INTO specialties (id, name_bn, name_en)
VALUES ('physiology', 'ফিজিওলজি', 'Physiology');

WITH rel(doctor_id, specialty_id) AS (
  VALUES
    ('kmc-mijanur-rahman-sardar', 'physiology')
)
INSERT OR IGNORE INTO doctor_specialties (doctor_id, specialty_id)
SELECT d.id, rel.specialty_id
FROM doctors d
JOIN rel ON rel.doctor_id = d.id
WHERE EXISTS (SELECT 1 FROM specialties s WHERE s.id = rel.specialty_id);

WITH rel(doctor_id, specialty_id) AS (
  VALUES
    ('kmc-tarikul-islam', 'plastic-surgery'),
    ('kmc-srabonti-ghosh', 'microbiology'),
    ('kmc-din-ul-islam', 'microbiology'),
    ('kmc-shahanaz-pervin', 'microbiology'),
    ('kmc-rana-kumar-biswas', 'gastro'),
    ('kmc-sm-tushar-alom', 'microbiology'),
    ('kmc-joyanta-kumar-das', 'gyne'),
    ('kmc-md-showkat-ali', 'child'),
    ('kmc-mahabubur-roshed', 'pathology')
)
INSERT OR IGNORE INTO doctor_specialties (doctor_id, specialty_id)
SELECT d.id, rel.specialty_id
FROM doctors d
JOIN rel ON rel.doctor_id = d.id
WHERE EXISTS (SELECT 1 FROM specialties s WHERE s.id = rel.specialty_id);
