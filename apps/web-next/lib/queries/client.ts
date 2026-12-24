import { createDb, type Database } from "@playlist-party/db";

const { DATABASE_URL } = process.env;

if (!DATABASE_URL) {
  throw new Error("DATABASE_URL environment variable is required");
}

declare global {
  var playlistPartyDb: Database | undefined;
}

// Next.js dev re-evaluates this module on every HMR reload; caching the
// client on `global` reuses the same pool instead of leaking a new one.
export const db =
  global.playlistPartyDb ?? createDb({ connectionString: DATABASE_URL }).db;
global.playlistPartyDb = db;
