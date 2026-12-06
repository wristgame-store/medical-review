# Medical Review — Bengali-first healthcare directory

A Bangladesh-focused doctor and hospital directory with patient reviews. Directory entries are sourced from publicly listed information on the official hospital websites below. The site is an information directory, not a medical-advice service.

## Official directory sources

- Labaid: https://labaid.com.bd/en/doctors
- Green Life Hospital: https://greenlifehospital.com.bd/
- Apollo JMI: https://jmihospitals.com/doctors
- Central Hospital Limited: https://centralhospitalltdbd.com/consultants/

## Current directory import

- 5 hospital facilities in D1: Green Life Hospital, Apollo JMI, Central Hospital Limited, Labaid Cardiac Hospital, and Labaid Specialized Hospital.
- 327 published doctor records were imported from the public directory content accessible during the initial collection.
- Current import counts by facility: Green Life 152; Central Hospital 86; Labaid Cardiac 35; Labaid Specialized 41; Apollo JMI 14.
- The Labaid website lists multiple facilities; Cardiac and Specialized Hospital are represented separately.
- Some doctors may practice at more than one facility. Affiliations are stored separately from doctor profiles.
- The four earlier fictional demo doctor records and three demo hospital records are archived/draft and are not shown in the public directory.
- Public profile images, private personal contact information, and unverified chamber schedules were not copied. Missing credentials remain blank rather than being invented.
- The first import is a useful starting directory, not a guarantee that every consultant currently employed by each hospital is included. Apollo JMI's page indicates 119 total results; only the first accessible page was imported. Please verify entries and complete additional pages before describing the directory as exhaustive.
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
- Worker source: `workers/medical-review-api.js`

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
3. Add secure administrator authentication, role-protected review moderation, and admin-only doctor/hospital editing. The current admin dashboard is still a visual prototype and is not secure.
4. Add Turnstile or equivalent anti-abuse protection, privacy notice, consent process, and appropriate handling of user data.
5. Add a user identity/verification strategy to reduce fake or abusive reviews. The current review form stores anonymous submissions as pending.
6. Do not reuse hospital profile photos or copy extended profile biographies without permission. Obtain permission for image reuse and any protected content.
7. Run an end-to-end test against the deployed website after the connected frontend build finishes.

## Privacy and safety

Do not store passwords, API tokens, or secrets in frontend code or GitHub. Do not collect or publish patient records or sensitive medical details. Encourage reviewers not to include personally identifying health information. Doctor directory data does not establish clinical quality, and user reviews should not replace professional medical advice or emergency care.
