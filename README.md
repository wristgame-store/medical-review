# Medical Review — Bengali-first healthcare directory

A Bangladesh-focused doctor and hospital directory with patient reviews. Directory entries are sourced from publicly listed information on the official hospital websites below. The site is an information directory, not a medical-advice service.

## Official directory sources

- Labaid: https://labaid.com.bd/en/doctors
- Green Life Hospital: https://greenlifehospital.com.bd/
- Apollo JMI: https://jmihospitals.com/doctors
- Central Hospital Limited: https://centralhospitalltdbd.com/consultants/

## Current directory import

- 5 hospital facilities in D1: Green Life Hospital, Apollo JMI, Central Hospital Limited, Labaid Cardiac Hospital, and Labaid Specialized Hospital.
- 451 published doctor profiles are currently stored, linked to 5 hospital facilities and categorized across 41 specialties (731 doctor-to-specialty links).
- Current affiliation counts by facility: Green Life 152; Central Hospital 89; Labaid Cardiac 47; Labaid Specialized 53; Apollo JMI 111. A doctor can be affiliated with more than one facility.
- The Labaid website lists multiple facilities; Cardiac and Specialized Hospital are represented separately.
- Some doctors may practice at more than one facility. Affiliations are stored separately from doctor profiles.
- The four earlier fictional demo doctor records and three demo hospital records are archived/draft and are not shown in the public directory.
- Public profile images, private personal contact information, and unverified chamber schedules were not copied. Missing credentials remain blank rather than being invented.
- This is a substantial initial import, not a guarantee that every currently available consultant is included. Apollo JMI's directory indicates 119 total results; 111 unique profiles are currently imported. Central Hospital says it has more than 88 doctors; 89 directory profiles are imported. Additional pages and current availability still need verification before describing the directory as exhaustive.
- Source links are stored with the doctor/hospital records so visitors can open the original hospital listing. Directory information can change; confirm chamber availability and appointment details directly with the hospital.

## Cloudflare backend

- D1 database: `medical-review-db`
- Database ID: `b8eb1ed7-d0a5-467c-92de-cce6613fd10b`
- API Worker: `medical-review-api`
- API base URL: `https://medical-review-api.skytechltd005.workers.dev`
- D1 schema: `migrations/0001_initial_schema.sql`
- Demo seed history: `migrations/0002_demo_directory_seed.sql` (the demo records are archived/draft)
- Rate-limit schema: `migrations/0003_api_rate_limits.sql`
- Official directory import: `migrations/0004_official_hospital_directory_import.sql`
- Expanded specialty catalog and doctor links: `migrations/0005_specialty_catalog_and_links.sql`
- Apollo JMI directory expansion: `migrations/0006_apollo_jmi_directory_expansion.sql`
- Labaid directory expansion: `migrations/0009_labaid_directory_expansion.sql`
- Central Hospital consultant additions: `migrations/0010_central_hospital_additional_consultants.sql`
- Apollo JMI additional consultant profiles: `migrations/0011_apollo_jmi_additional_consultants.sql`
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
- `POST /api/reviews` — stores a new review as pending moderation.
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
