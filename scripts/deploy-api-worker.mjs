import { readFile } from "node:fs/promises";

const accountId = process.env.CLOUDFLARE_ACCOUNT_ID || "58acf9a8aef0ad1171941b8974e73bbe";
const apiToken = process.env.CLOUDFLARE_API_TOKEN;
const workerName = "medical-review-api";
const databaseId = "b8eb1ed7-d0a5-467c-92de-cce6613fd10b";
const healthUrl = "https://medical-review-api.skytechltd005.workers.dev/api/health";

if (!accountId || !apiToken) {
  throw new Error("Cloudflare credentials are missing from GitHub Actions secrets.");
}

async function api(path, options = {}) {
  const response = await fetch("https://api.cloudflare.com/client/v4" + path, {
    ...options,
    headers: {
      Authorization: "Bearer " + apiToken,
      ...(options.headers || {})
    }
  });
  const body = await response.json().catch(() => ({}));
  if (!response.ok || body.success === false) {
    throw new Error("Cloudflare API " + response.status + ": " + JSON.stringify(body.errors || body));
  }
  return body;
}

const source = await readFile("workers/medical-review-api.js", "utf8");
const reviewPhotoMigration = await readFile("migrations/0002_review_photos.sql", "utf8");
const batchOneDirectoryMigration = await readFile("migrations/0018_batch1_neighborhood_directory.sql", "utf8");
const batchTwoDirectoryMigration = await readFile("migrations/0019_batch2_neighborhood_directory.sql", "utf8");
const batchThreeDirectoryMigration = await readFile("migrations/0020_batch3_neighborhood_directory.sql", "utf8");
const batchFourDirectoryMigration = await readFile("migrations/0021_batch4_neighborhood_directory.sql", "utf8");
const batchFourSupplementMigration = await readFile("migrations/0022_batch4_supplement.sql", "utf8");
const batchFourAreaNormalizationMigration = await readFile("migrations/0023_batch4_area_normalization.sql", "utf8");
const batchFourAdditionalFacilitiesMigration = await readFile("migrations/0024_batch4_additional_facilities.sql", "utf8");
const batchFourIbnSinaMigration = await readFile("migrations/0025_batch4_ibnsina_malibagh.sql", "utf8");
const batchFourWafidMigration = await readFile("migrations/0026_batch4_wafid_centres.sql", "utf8");
const batchFourAddressCorrectionMigration = await readFile("migrations/0027_batch4_address_corrections.sql", "utf8");
const batchFiveDirectoryMigration = await readFile("migrations/0028_batch5_neighborhood_directory.sql", "utf8");
const batchSixDirectoryMigration = await readFile("migrations/0029_batch6_neighborhood_directory.sql", "utf8");
const batchSixAreaLabelMigration = await readFile("migrations/0030_batch6_area_label_correction.sql", "utf8");
const batchSixFinalDetailsMigration = await readFile("migrations/0031_batch6_final_facility_details.sql", "utf8");
const firstTwoBatchesReconciliationMigration = await readFile("migrations/0032_first_two_batches_reconciliation.sql", "utf8");
const chattogramDoctorMigration = await readFile("migrations/0014_chattogram_medical_college_draft_doctors.sql", "utf8");
const mymensinghDoctorMigration = await readFile("migrations/0015_mymensingh_medical_college_draft_doctors.sql", "utf8");
const rajshahiDoctorMigration = await readFile("migrations/0016_rajshahi_medical_college_medicine_draft_doctors.sql", "utf8");
const khulnaDoctorMigration = await readFile("migrations/0017_khulna_medical_college_draft_doctors.sql", "utf8");

console.log("Applying DocRating database migrations...");
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: reviewPhotoMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchOneDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchTwoDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchThreeDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourSupplementMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourAreaNormalizationMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourAdditionalFacilitiesMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourIbnSinaMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourWafidMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFourAddressCorrectionMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchFiveDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchSixDirectoryMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchSixAreaLabelMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: batchSixFinalDetailsMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: firstTwoBatchesReconciliationMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: chattogramDoctorMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: mymensinghDoctorMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: rajshahiDoctorMigration })
});
await api("/accounts/" + accountId + "/d1/database/" + databaseId + "/query", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ sql: khulnaDoctorMigration })
});
const metadata = {
  main_module: "worker.js",
  compatibility_date: "2026-12-06",
  compatibility_flags: [],
  bindings: [
    { type: "d1", name: "DB", database_id: databaseId }
  ],
  // Retain the existing ADMIN_SETUP_KEY secret without reading or exposing its value.
  keep_bindings: ["secret_text"],
  annotations: {
    "workers/message": "Deploy DocRating API from GitHub main"
  }
};

const form = new FormData();
form.append("metadata", new Blob([JSON.stringify(metadata)], { type: "application/json" }));
form.append("worker.js", new Blob([source], { type: "application/javascript+module" }), "worker.js");

console.log("Deploying DocRating API Worker...");
await api("/accounts/" + accountId + "/workers/scripts/" + workerName, {
  method: "PUT",
  body: form
});

const health = await fetch(healthUrl, { headers: { "Cache-Control": "no-cache" } });
const result = await health.json().catch(() => ({}));
if (!health.ok || result.ok !== true || result.database !== "connected") {
  throw new Error("API deployment health check failed: " + JSON.stringify(result));
}
console.log("DocRating API deployed and database health check passed.");
