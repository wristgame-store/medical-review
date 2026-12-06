# Shusthota — frontend prototype

A new, standalone Bengali-first healthcare directory prototype. All people, organisations, ratings, and reviews are fictional sample content; generated images are illustrative. Review and report submissions are intentionally not persisted. The admin interface is an unauthenticated visual prototype, not a production administration system.

## Run locally

```sh
npm install
npm run dev
```

`npm run build` builds the static frontend. Language preference is stored in browser localStorage. Search and navigation work against local sample data.

## Future Cloudflare architecture (not implemented)

- Serve the frontend as Workers static assets; route `/api/*` to a Worker.
- Use a single Cloudflare D1 database for doctors, hospitals, affiliations, locations, users, reviews, reports, moderation and featured content. Design migrations and indexes before provisioning.
- Store profile images in Cloudflare R2 with controlled upload endpoints and image validation.
- Implement real identity, role-based access, verification, server-side validation, moderation, rate limiting, audit logging and security controls before any production launch. Keep secrets in Worker bindings, never frontend code.
- No database, R2 bucket, deployment, authentication or external backend is created in this phase.

## Prototype directory and review limitations

The homepage's most-reviewed lists are sorted by the fictional sample review counts. The highest-rated list excludes records with fewer than five sample reviews and sorts by sample rating, then sample review count. These numbers are illustrative and are not calculated from real or persisted reviews. The directory searches local sample names, specialties, hospital names and areas. Sample reviews are unverified; the form and report interface are previews and do not submit or store information. Verification and moderation require a future backend.
