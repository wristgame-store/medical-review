# Dhaka Data Collection Status

Last checked: 2026-12-08

## Current live D1 snapshot (read-only audit)

- Total hospital/facility rows: 8,472 across Bangladesh.
- Dhaka City filter used by the website: 940 published facilities.
- All 940 filtered Dhaka City records have a source URL, area, and facility type.
- 61 of the 940 records have no address; 211 have no phone number. These fields remain blank when not available.
- The 940 records are mixed facility types, not 940 general hospitals: 608 Private Hospital / Clinic, 277 NGO Hospital/Clinic, and 55 across other hospital categories.
- 451 published doctor profiles are currently linked to Dhaka City facilities; 136 other doctor records are draft nationally.
- The published doctor profiles are not an exhaustive Dhaka doctor register.

## New Dhaka doctor batches prepared on this branch

The following SQL data migrations are prepared but **not applied** to production:

- `0018_dhaka_nitor_doctor_drafts.sql`: 19 draft candidates from the official NITOR doctor roster.
- `0019_dhaka_medical_college_doctor_drafts.sql`: 6 draft candidates from the official Dhaka Medical College Hospital department directory.
- `0020_dhaka_evercare_doctor_drafts.sql`: 19 draft candidates from the official Evercare Hospital Dhaka directory.
- `0021_dhaka_evercare_additional_doctor_drafts.sql`: 20 additional draft candidates from the same official Evercare directory.
- `0022_dhaka_birdem_doctor_drafts.sql`: 29 draft candidates from BIRDEM's official doctor directory; also adds BIRDEM affiliations for two existing profiles rather than duplicating them.
- `0023_dhaka_ibnsina_doctor_drafts.sql`: 18 draft candidates linked only to Ibn Sina Specialized Hospital, Dhanmondi or Ibn Sina Medical College Hospital, Kallyanpur. Diagnostic-centre-only affiliations are held back until their facility records are verified.
- `0024_dhaka_united_hospital_doctor_drafts.sql`: 4 draft candidates from United Hospital's official consultant profiles.

Total prepared: 115 new draft doctor candidates and 2 additional hospital affiliations. The draft status is intentional: source pages do not provide every credential or chamber detail, and no unsupported information is invented. Missing phone numbers, emails, qualifications, and chamber schedules are left blank.

## Validation and safety

- All 7 migration files were fetched back from this branch after commit.
- All 325 INSERT statements across these files passed read-only `EXPLAIN` validation against the current D1 schema.
- The live D1 row counts were rechecked after validation and remained unchanged: 8,472 hospitals/facilities; 587 doctors (451 published, 136 draft).
- No production rows were inserted, updated, deleted, or published by this work.
- One repeated facility name, Royal Multispeciality Hospital, appears at two different Mohammadpur addresses in the DGHS registry. Both records were retained because the addresses differ; they were not merged on name alone.

## Remaining Dhaka work

1. Continue collecting and deduplicating official doctor directories from additional Dhaka hospitals and medical institutions.
2. Review the prepared draft records against individual profiles where available; keep uncertain credentials and contact details blank.
3. Audit the 940 facility records for current status and any same-name/same-address duplicates without merging distinct branches.
4. Reconcile the migration history with the actual D1/Turso schema before applying any data migrations.
5. Take/verify a durable backup, apply the approved Dhaka batch safely, run application and API tests, and only then make the Dhaka data public.
6. Start Chattogram only after the Dhaka scope is completed and verified.
