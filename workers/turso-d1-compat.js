import { createClient } from "@libsql/client/web";

/**
 * Small D1-compatible facade for the subset used by DocRating.
 * It intentionally exposes only prepare/bind/first/all/run; no D1 binding
 * or production database is changed by this adapter.
 */
export function createD1Compat(client) {
  const makeStatement = (sql, args = []) => ({
    bind(...nextArgs) {
      return makeStatement(sql, nextArgs);
    },
    async first(column) {
      const result = await client.execute({ sql, args });
      const row = result.rows[0] ?? null;
      if (column && row) return row[column] ?? null;
      return row;
    },
    async all() {
      const result = await client.execute({ sql, args });
      return {
        success: true,
        results: result.rows,
        meta: {
          changes: Number(result.rowsAffected ?? 0),
          last_row_id: result.lastInsertRowid == null ? null : String(result.lastInsertRowid),
          rows_read: Number(result.rowsRead ?? 0),
          rows_written: Number(result.rowsWritten ?? 0)
        }
      };
    },
    async run() {
      const result = await client.execute({ sql, args });
      return {
        success: true,
        meta: {
          changes: Number(result.rowsAffected ?? 0),
          last_row_id: result.lastInsertRowid == null ? null : String(result.lastInsertRowid),
          rows_read: Number(result.rowsRead ?? 0),
          rows_written: Number(result.rowsWritten ?? 0)
        }
      };
    }
  });

  return {
    prepare(sql) {
      return makeStatement(sql);
    }
  };
}

export function createTursoD1Compat(env) {
  if (!env.TURSO_DATABASE_URL || !env.TURSO_AUTH_TOKEN) {
    throw new Error("Turso database URL or auth token is not configured.");
  }
  const client = createClient({
    url: env.TURSO_DATABASE_URL,
    authToken: env.TURSO_AUTH_TOKEN
  });
  return createD1Compat(client);
}
