# Shusthota — Medical Review prototype

A Bengali-first healthcare directory prototype for Bangladesh. All current doctor and hospital records are fictional sample content. Do not treat them as verified real-world listings or medical advice.

## Frontend

- React + Vite static frontend.
- Run locally with `npm install` and `npm run dev`.
- Build with `npm run build`.
- Cloudflare deployment is connected to this GitHub repository.

## Cloudflare backend status

- D1 database: `medical-review-db`.
- Initial schema is in `migrations/0001_initial_schema.sql`.
- Demo directory seed data is in `migrations/0002_demo_directory_seed.sql`.
- API rate-limit table is in `migrations/0003_api_rate_limits.sql`.
- Worker API: `medical-review-api`, bound to D1 as `DB`.
- Worker URL: `https://medical-review-api.skytechltd005.workers.dev`.

### API endpoints

- `GET /api/health` — database health.
- `GET /api/doctors` — published doctor profiles.
- `GET /api/hospitals` — published hospital profiles.
- `GET /api/specialties` — active specialties.
- `GET /api/reviews?doctor_id=<id>` or `?hospital_id=<id>` — approved reviews.
- `POST /api/reviews` — submits a review into pending moderation.
- `POST /api/reports` — submits a report against an approved review.

Public write endpoints have basic per-IP request limiting. Review text is validated and is not published until approved.

## Important production work still required

- The current doctor and hospital pages still contain fictional frontend sample data; the API read endpoints are available but the directory UI still needs to be switched over to database-backed data.
- The admin dashboard remains a visual prototype. There is no administrator login, role-protected moderation API, or secure first-admin setup yet.
- Add Turnstile or equivalent anti-abuse verification, stronger abuse monitoring, and appropriate privacy notices before public launch.
- Replace fictional sample records with verified information and obtain appropriate consent before publishing patient reviews.
- Add image storage and controlled upload handling (for example, Cloudflare R2) if profile image uploads are required.
- Test the deployed API from the live website and complete security review before treating the platform as production-ready.

## Safety and privacy

Never put passwords, API tokens, or other secrets in frontend code or GitHub. Do not publish sensitive patient information. A review should not contain identifiable medical details. The platform is an information and experience directory, not a substitute for professional medical advice or emergency care.
