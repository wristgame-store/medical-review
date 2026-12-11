import test from "node:test";
import assert from "node:assert/strict";
import { createD1Compat } from "../workers/turso-d1-compat.js";

function fakeClient(result) {
  const calls = [];
  return {
    calls,
    async execute(input) {
      calls.push(input);
      return result;
    }
  };
}

test("D1-compatible first() returns the first row and supports a column", async () => {
  const client = fakeClient({ rows: [{ id: "abc", name: "Dhaka" }] });
  const db = createD1Compat(client);
  assert.deepEqual(await db.prepare("SELECT id,name FROM hospitals WHERE id=?").bind("abc").first(), { id: "abc", name: "Dhaka" });
  assert.equal(await db.prepare("SELECT name FROM hospitals WHERE id=?").bind("abc").first("name"), "Dhaka");
  assert.deepEqual(client.calls[0], { sql: "SELECT id,name FROM hospitals WHERE id=?", args: ["abc"] });
});

test("D1-compatible all() returns results and metadata", async () => {
  const client = fakeClient({ rows: [{ id: "1" }, { id: "2" }], rowsAffected: 0, rowsRead: 2, rowsWritten: 0 });
  const db = createD1Compat(client);
  const result = await db.prepare("SELECT id FROM hospitals").all();
  assert.equal(result.results.length, 2);
  assert.equal(result.meta.rows_read, 2);
});

test("D1-compatible run() maps rowsAffected to meta.changes", async () => {
  const client = fakeClient({ rows: [], rowsAffected: 1, lastInsertRowid: 42, rowsWritten: 1 });
  const db = createD1Compat(client);
  const result = await db.prepare("UPDATE users SET status=? WHERE id=?").bind("suspended", "u1").run();
  assert.equal(result.meta.changes, 1);
  assert.equal(result.meta.last_row_id, "42");
  assert.deepEqual(client.calls[0].args, ["suspended", "u1"]);
});
