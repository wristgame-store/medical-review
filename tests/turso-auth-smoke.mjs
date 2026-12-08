import { createClient } from "@libsql/client";
import assert from "node:assert/strict";

const base = "https://medical-review-api-turso-staging.skytechltd005.workers.dev";
const db = createClient({ url: process.env.TURSO_DATABASE_URL, authToken: process.env.TURSO_AUTH_TOKEN });
const suffix = `${process.env.GITHUB_RUN_ID || Date.now()}-${process.env.GITHUB_RUN_ATTEMPT || 1}`;
const email = `staging-patient-${suffix}@example.invalid`;
const password = `StagingOnly-${suffix}-Pass!`;
let patientId = null;
let checks = 0;
const facilityName = `DocRating Staging Facility ${suffix}`;
const doctorName = `DocRating Staging Doctor ${suffix}`;

async function request(path, { method = "GET", token, body } = {}) {
  const response = await fetch(base + path, {
    method,
    headers: {
      ...(body ? { "Content-Type": "application/json" } : {}),
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
    },
    ...(body ? { body: JSON.stringify(body) } : {}),
  });
  const raw = await response.text();
  let data;
  try { data = raw ? JSON.parse(raw) : {}; } catch { throw new Error(`${path}: non-JSON response (HTTP ${response.status})`); }
  return { status: response.status, data };
}
function check(condition, label) {
  assert.ok(condition, label);
  checks++;
  console.log(`PASS ${label}`);
}

try {
  const registered = await request("/api/auth/register", { method: "POST", body: { name: "DocRating Staging Test", email, password } });
  check(registered.status === 201 && registered.data.user?.role === "user" && !!registered.data.token, "Patient registration creates a staging-only user and session");
  patientId = registered.data.user.id;

  const login = await request("/api/auth/login", { method: "POST", body: { email, password } });
  check(login.status === 200 && login.data.user?.id === patientId && !!login.data.token, "Patient login returns a valid session");

  const me = await request("/api/auth/me", { token: login.data.token });
  check(me.status === 200 && me.data.user?.id === patientId, "Patient /api/auth/me accepts valid session");

  const reviews = await request("/api/patient/reviews", { token: login.data.token });
  check(reviews.status === 200 && Array.isArray(reviews.data.data), "Patient reviews endpoint accepts valid session");

  const submitted = await request("/api/reviews", {
    method: "POST",
    token: registered.data.token,
    body: {
      custom_target: true,
      facility_name: facilityName,
      doctor_name: doctorName,
      rating: 5,
      title: "Staging review workflow test",
      body: "This is a temporary staging-only review used to verify pending review creation and safe withdrawal.",
      division_en: "Dhaka",
      district_en: "Dhaka",
    },
  });
  check(submitted.status === 201 && submitted.data.status === "pending" && !!submitted.data.id, "Patient can submit a review for a temporary unverified profile");

  const withReview = await request("/api/patient/reviews", { token: registered.data.token });
  check(withReview.status === 200 && withReview.data.data.some(x => x.id === submitted.data.id && x.status === "pending"), "New review appears in patient's own pending reviews");

  const withdrawn = await request(`/api/patient/reviews/${submitted.data.id}`, { method: "DELETE", token: registered.data.token });
  check(withdrawn.status === 200 && withdrawn.data.ok === true, "Patient can withdraw their own pending review");

  const logout = await request("/api/auth/logout", { method: "POST", token: login.data.token });
  check(logout.status === 200 && logout.data.ok === true, "Patient logout succeeds");

  const afterLogout = await request("/api/auth/me", { token: login.data.token });
  check(afterLogout.status === 401, "Patient session is rejected after logout");

  if (process.env.STAGING_ADMIN_EMAIL && process.env.STAGING_ADMIN_PASSWORD) {
    const adminLogin = await request("/api/admin/login", { method: "POST", body: { email: process.env.STAGING_ADMIN_EMAIL, password: process.env.STAGING_ADMIN_PASSWORD } });
    check(adminLogin.status === 200 && ["admin", "moderator"].includes(adminLogin.data.user?.role) && !!adminLogin.data.token, "Admin login returns a valid session");
    const summary = await request("/api/admin/summary", { token: adminLogin.data.token });
    check(summary.status === 200, "Admin summary accepts valid session");
    const adminLogout = await request("/api/admin/logout", { method: "POST", token: adminLogin.data.token });
    check(adminLogout.status === 200 && adminLogout.data.ok === true, "Admin logout succeeds");
    const adminAfterLogout = await request("/api/admin/summary", { token: adminLogin.data.token });
    check(adminAfterLogout.status === 401, "Admin session is rejected after logout");
  } else {
    console.log("SKIP Admin positive-session tests: STAGING_ADMIN_EMAIL/STAGING_ADMIN_PASSWORD GitHub Actions secrets are not configured.");
  }
  console.log(`AUTH_SMOKE_RESULT checks_passed=${checks}`);
} finally {
  if (patientId) {
    const hospitals = await db.execute({ sql: "SELECT id FROM hospitals WHERE name_en = ?", args: [facilityName] });
    const doctors = await db.execute({ sql: "SELECT id FROM doctors WHERE name_en = ?", args: [doctorName] });
    await db.execute({ sql: "DELETE FROM reviews WHERE user_id = ?", args: [patientId] });
    for (const row of doctors.rows) {
      await db.execute({ sql: "DELETE FROM doctor_hospitals WHERE doctor_id = ?", args: [row.id] });
      await db.execute({ sql: "DELETE FROM doctors WHERE id = ?", args: [row.id] });
    }
    for (const row of hospitals.rows) {
      await db.execute({ sql: "DELETE FROM hospitals WHERE id = ?", args: [row.id] });
    }
    await db.execute({ sql: "DELETE FROM user_sessions WHERE user_id = ?", args: [patientId] });
    await db.execute({ sql: "DELETE FROM users WHERE id = ? AND email = ?", args: [patientId, email] });
    console.log("CLEANUP staging-only patient, sessions, pending reviews and temporary profiles removed");
  }
  await db.close();
}
