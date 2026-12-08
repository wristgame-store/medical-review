# Medical Review — Bengali-first healthcare directory

A Bangladesh-focused doctor and hospital directory with patient reviews. Directory entries are sourced from publicly listed information on the official hospital websites below. The site is an information directory, not a medical-advice service.

## Official directory sources

- Labaid: https://labaid.com.bd/en/doctors
- Green Life Hospital: https://greenlifehospital.com.bd/
- Apollo JMI: https://jmihospitals.com/doctors
- Central Hospital Limited: https://centralhospitalltdbd.com/consultants/

## Current directory import

- 8,565 hospital and health-facility directory records are currently published in D1 across all 8 divisions: Dhaka 2,774; Chattogram 1,431; Rajshahi 1,226; Khulna 1,140; Rangpur 686; Barishal 511; Mymensingh 422; and Sylhet 375. The DGHS-derived directory includes multiple facility types, not only hospitals.
- The Dhaka City area filter returns 1,041 published hospital/health-facility records: 1,039 distinct English names, with two repeated names representing separate branches at different addresses. Of these, 1,038 records retain a source URL (920 DGHS Facility Registry profiles and 118 other public provider/directory sources); 3 local-listing entries have no direct source URL, 60 have no address, and 219 have no phone number recorded. Missing details are intentionally left blank.
- Dhaka City Batch 1 (west and northwest Dhaka) contains 259 published facilities mapped across 19 of its 20 target areas. Of these, 245 have DGHS Facility Registry source links and 14 have other public-source links; 5 have no address and 59 have no phone recorded. No facility could be independently verified in Asad Gate during this pass.
- Dhaka City Batch 2 (Mirpur and Uttara) contains 144 published facilities mapped across all 20 target areas. Of these, 128 have DGHS Facility Registry source links, 14 have other public-source links, and 2 have no direct source URL; 6 have no address and 37 have no phone recorded.
- Dhaka City Batch 3 (north and northeast Dhaka) contains 151 published facilities mapped across 18 of its 20 target areas. Of these, 104 have DGHS Facility Registry source links, 46 have other public-source links, and 1 has no direct source URL; 4 have no address and 19 have no phone recorded. No facility could be independently verified in Airport or Diabari during this pass. Facility types are retained rather than labelling every entry as a hospital.
- Dhaka City Batch 4 (east and central Dhaka) contains 145 published facilities mapped across all 20 target areas. Of these, 123 have DGHS Facility Registry source links and 22 have other public-source links; 12 have no address and 29 have no phone recorded. Existing records were re-mapped using facility addresses where reliable, and uncertain details remain blank.
- Dhaka City Batch 5 (central and south Dhaka) contains 134 published facilities mapped across all 20 target areas. Of these, 121 have DGHS Facility Registry source links and 13 have other public-source links; 13 have no address and 26 have no phone recorded. Facility types are retained rather than labelling every entry as a hospital.
- Dhaka City Batch 6 (Old Dhaka and southeast Dhaka) contains 200 published facilities mapped across 19 of its 21 target areas. Of these, 191 have DGHS Facility Registry source links and 9 have other public-source links; 14 have no address and 43 have no phone recorded. No facility could be independently verified in Dholai Khal or Palashi during this pass. Facility types are retained rather than labelling every entry as a hospital.
- Across the six batches, 1,033 facilities are assigned to a specific target area. Eight additional city records remain at broad labels (3 Mirpur, 2 Gulshan, and 3 Dhaka) because the available source does not establish a more precise neighborhood. In total, 116 of the 121 target areas have at least one published facility; the remaining five are Asad Gate, Airport, Diabari, Dholai Khal, and Palashi.
- The complete 1,041-row Dhaka City list is served by the Hospitals API. The CSV export source at `/dhaka-hospital-clinic-directory.csv` has also been refreshed; its static asset deployment has completed. The CSV includes English/Bangla names, area, facility type, address, phone (blank if not listed), and source URL. It includes mixed facility types and should not be described as 1,041 general hospitals.
- 451 doctor profiles are currently published. The doctor directory is an initial import, not an exhaustive or independently verified national register.
- 136 additional doctor profiles remain in draft and are not publicly exposed pending further verification; 4 of these drafts have no source URL. Hospital records include 2 draft and 2 archived records, which are not publicly exposed.
- Source URLs are stored wherever a reliable public source is available; missing source URLs remain blank rather than being inferred. Visitors should still confirm current chamber schedules, availability, and contact details directly with the source facility.
- 352 of the 451 published doctor profiles do not have a registration number recorded. Three existing duplicate registration-number groups remain for manual review; they were not deleted or merged without verification.
- The admin API checks registration-number duplicates when a doctor is added or when an existing registration number is changed. Existing duplicate values can still be edited without changing that value while they are being reviewed.
- No patient reviews have been submitted yet. New reviews are stored as pending and are not public until moderated.
- The DGHS Facility Registry is a source for future expansion, but it includes many kinds of health facilities, offices, clinics, and institutions—not only hospitals. Filter by facility type and verify records before publishing them as hospitals.
- Public profile images, private personal contact information, and unverified chamber schedules are not copied. Missing credentials remain blank rather than being invented.

Official DGHS source: https://hris.mohfw.gov.bd/public/facility-registry/

## Cloudflare backend

- Public website: https://docrating.skytechltd005.workers.dev (Worker: `docrating`)
- D1 database: `medical-review-db`
- Database ID: `b8eb1ed7-d0a5-467c-92de-cce6613fd10b`
- API Worker: `medical-review-api`
- API base URL: `https://medical-review-api.skytechltd005.workers.dev`
- D1 schema: `migrations/0001_initial_schema.sql`
- Patient dashboard uniqueness safeguards: `migrations/0012_patient_review_constraints.sql`
- Demo seed history: `migrations/0002_demo_directory_seed.sql` (the demo records are archived/draft)
- Rate-limit schema: `migrations/0003_api_rate_limits.sql`
- Official directory import: `migrations/0004_official_hospital_directory_import.sql`
- Expanded specialty catalog and doctor links: `migrations/0005_specialty_catalog_and_links.sql`
- Apollo JMI directory expansion: `migrations/0006_apollo_jmi_directory_expansion.sql`
- Labaid directory expansion: `migrations/0009_labaid_directory_expansion.sql`
- Central Hospital consultant additions: `migrations/0010_central_hospital_additional_consultants.sql`
- Apollo JMI additional consultant profiles: `migrations/0011_apollo_jmi_additional_consultants.sql`
- Dhaka City neighborhood directory — Batch 1: `migrations/0018_batch1_neighborhood_directory.sql`
- Dhaka City neighborhood directory — Batch 2: `migrations/0019_batch2_neighborhood_directory.sql`
- Dhaka City neighborhood directory — Batch 3: `migrations/0020_batch3_neighborhood_directory.sql`
- Dhaka City neighborhood directory — Batch 4: `migrations/0021_batch4_neighborhood_directory.sql`
- Dhaka City neighborhood directory — Batch 4 supplemental corrections: `migrations/0022_batch4_supplement.sql`
- Dhaka City Batch 4 additional verified facilities: `migrations/0024_batch4_additional_facilities.sql`
- Dhaka City Batch 4 Ibn Sina Malibagh branch: `migrations/0025_batch4_ibnsina_malibagh.sql`
- Dhaka City Batch 4 additional Wafid/provider-listed centres: `migrations/0026_batch4_wafid_centres.sql`
- Dhaka City Batch 4 address-based corrections: `migrations/0027_batch4_address_corrections.sql`
- Dhaka City neighborhood directory — Batch 5: `migrations/0028_batch5_neighborhood_directory.sql`
- Dhaka City neighborhood directory — Batch 6: `migrations/0029_batch6_neighborhood_directory.sql`
- Dhaka City Batch 6 Bengali area-label correction: `migrations/0030_batch6_area_label_correction.sql`
- Dhaka City Batch 6 final facility details: `migrations/0031_batch6_final_facility_details.sql`
- Dhaka City Batch 1 and 2 address-based reconciliation: `migrations/0032_first_two_batches_reconciliation.sql`
- Dhaka City area-name normalization: `migrations/0023_batch4_area_normalization.sql`
- Full specialty remapping after expansion: `migrations/0007_rebuild_doctor_specialty_links.sql`
- Remaining specialty categories: `migrations/0008_add_remaining_specialties.sql`
- Worker source: `workers/medical-review-api.js`
- API deploy config: `wrangler.api.toml`
- Admin UI: `/admin` (first-admin setup is available only before an admin account exists)
- Admin API: `POST /api/admin/setup`, `POST /api/admin/login`, `POST /api/admin/logout`, `GET /api/admin/summary`, `GET/PATCH /api/admin/reviews`, `GET/PATCH /api/admin/reports`, `GET/PATCH /api/admin/doctors`, and `GET/PATCH /api/admin/hospitals`.
- Keep `ADMIN_SETUP_KEY` in Cloudflare Worker secrets only; never add it to frontend code or GitHub.

### API endpoints

- `GET /api/health` — database health.
- `GET /api/doctors` — published doctors, affiliations, qualifications, source links, review counts.
- `GET /api/doctors?search=<term>` — search doctor name, specialty, qualification, and hospital name.
- `GET /api/doctors?hospital_id=<id>` — filter by hospital.
- `GET /api/hospitals` — published hospital facilities and doctor counts.
- `GET /api/specialties` — active specialties.
- `GET /api/reviews?doctor_id=<id>` or `?hospital_id=<id>` — approved reviews.
- `POST /api/reviews` — stores a new review as pending moderation; requires a patient session.
- `GET /api/patient/reviews` — returns the signed-in patient's own reviews and moderation status.
- `DELETE /api/patient/reviews/<id>` — withdraws only the signed-in patient's pending review.
- `POST /api/reports` — submits a report against an approved review.

The API has basic per-IP limits on public write requests. Reviews are not published until approved.

## Important work still required before public launch

1. Finish importing all remaining directory pages, especially Apollo JMI's remaining pages and any additional current consultants not included in this first batch.
2. Verify each doctor profile and active hospital affiliation with the hospital before marking the entry as fully verified.
3. Secure admin foundation is implemented: one-time first-admin setup protected by the Worker secret `ADMIN_SETUP_KEY`, password hashing, expiring server-side sessions, review approval/rejection/hiding, report handling, and admin-only doctor/hospital profile editing. Complete a live end-to-end test and set the initial admin account before public launch.
4. Add Turnstile or equivalent anti-abuse protection, privacy notice, consent process, and appropriate handling of user data.
5. Add a user identity/verification strategy to reduce fake or abusive reviews. The current review form stores anonymous submissions as pending.
6. Do not reuse hospital profile photos or copy extended profile biographies without permission. Obtain permission for image reuse and any protected content.
7. Run an end-to-end test against the deployed website after the connected frontend build finishes.

## Privacy and safety

Do not store passwords, API tokens, or secrets in frontend code or GitHub. Do not collect or publish patient records or sensitive medical details. Encourage reviewers not to include personally identifying health information. Doctor directory data does not establish clinical quality, and user reviews should not replace professional medical advice or emergency care.
