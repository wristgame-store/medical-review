# DocRating → Turso Free Migration Plan

Status: D1 data import is complete and verified. A D1-compatible Turso adapter has been implemented on the isolated `turso-staging-adapter` branch, deployed to a separate staging Worker, and passed read-only API smoke tests. Production traffic remains on Cloudflare D1; no cutover has occurred.

## 1. Current source
- Cloudflare D1 database: `medical-review-db`
- Database ID: `b8eb1ed7-d0a5-467c-92de-cce6613fd10b`
- Worker config: `wrangler.api.toml`
- API entry point: `workers/medical-review-api.js`
- Existing schema: SQLite/D1-compatible tables defined in repository migrations.
- A Cloudflare D1 SQL export was successfully generated on 2026-12-07 using D1 export format. The signed download URL is temporary and must be saved to an owner-controlled location before expiry. This repository intentionally does not contain the exported data, user records, reviews, password hashes, or any credentials.

## 2. Tables and relationships to preserve
Preserve all application tables and data, including:
- hospitals
- doctors
- specialties
- doctor_hospitals
- doctor_specialties
- users
- user_sessions
- admin_sessions
- reviews
- review_photos
- review_reports
- site_settings
- api_rate_limits

Do not copy Cloudflare's internal `_cf_KV` table. Preserve primary keys and foreign-key relationships. Do not regenerate IDs.

## 3. Compatibility work
Turso is libSQL/SQLite-compatible, but the current Worker uses the D1 binding API (`env.DB.prepare().bind().first()/all()/run()`). A compatibility adapter has now been implemented on the isolated `turso-staging-adapter` branch using `@libsql/client/web`. It maps the subset used by the API (`prepare`, `bind`, `first`, `all`, `run`) to libSQL operations.

- Adapter unit tests: 3/3 passed.
- A separate Cloudflare staging Worker, `medical-review-api-turso-staging`, is deployed with `TURSO_DATABASE_URL` and `TURSO_AUTH_TOKEN` stored as Worker secrets.
- Read-only smoke tests passed for `/api/health`, `/api/divisions`, `/api/specialties`, `/api/hospitals?district=Dhaka`, `/api/doctors?search=`, and `/api/reviews/recent`.
- The staging Worker is isolated from the live Worker, but it currently reads from the migrated Turso destination database. Smoke tests were GET-only and did not create, update, or delete records.
- The adapter branch has not been merged into `main`; this avoids changing the current D1 production deployment before full acceptance testing.

## 4. Safe migration sequence
1. Download and retain the full D1 SQL export in a private location. Keep at least two copies.
2. Record a source snapshot timestamp and current D1 row counts for each application table.
3. Create a new Turso database in the Free organization; do not delete or rename D1.
4. Import schema and data into Turso in foreign-key-safe order. Use a staging database first if import needs transformations.
5. Compare table row counts, primary-key counts, null/empty fields, and foreign-key orphans between D1 and Turso.
6. Run API smoke tests against Turso: health and public read-only endpoints are complete; patient sign-in, review submission, review moderation, and admin edits remain to be tested.
7. Test create/update/delete flows with disposable test records, then remove only those test records.
8. Deploy a staging Worker using Turso secrets and test the full website: isolated staging Worker deployment and read-only smoke tests are complete; full website and write-flow tests remain.
9. Take a final D1 export immediately before cutover. Briefly pause writes or use a controlled final delta so no new reviews/accounts are lost.
10. Switch production Worker to Turso only after all checks pass. Keep D1 intact and read-only for rollback.
11. Monitor errors and counts. Roll back the Worker binding to D1 if any critical check fails.
12. Delete D1 only after an agreed observation period and a separately verified backup.

## 5. Acceptance checks before production cutover
- Every application table has matching row counts.
- All primary keys are preserved.
- No orphaned doctor/hospital, review/user, or specialty links.
- Existing patient password hashes still authenticate.
- Admin and patient sessions behave correctly (or expire/re-authenticate according to the agreed policy).
- New reviews are written to Turso and visible through the API.
- Hospital and doctor search, filtering, pagination, and admin edits work.
- No credentials or private database dumps are committed to GitHub.

## 6. Free-plan limits and operational note
Turso Free is not unlimited. Verify the current organization-level quotas in the Turso dashboard before production use, set usage alerts where available, and design caching/batching to reduce reads and writes. Current public pricing page lists monthly quotas; these may change.

## 7. Current state
- D1 export job: completed successfully.
- Local/private durable copy of the exported SQL: not yet confirmed.
- Turso database and GitHub Actions credentials: configured; 13 application tables and 10,572 rows imported successfully.
- Application adapter: implemented and unit-tested on branch `turso-staging-adapter`; not merged to `main`.
- Staging Worker: deployed at `https://medical-review-api-turso-staging.skytechltd005.workers.dev`; six read-only endpoint checks passed. Patient/admin authentication and write/moderation flows are not yet tested.
- Durable owner-controlled backup copy: still not confirmed; the D1 export used by GitHub Actions was temporary runner storage.
- Production Worker and website: remain on Cloudflare D1. Production cutover: not started and requires separate explicit approval.
