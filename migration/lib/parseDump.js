/**
 * lib/parseDump.js
 * -----------------------------------------------------------------------
 * Reads a raw mysqldump .sql file and returns:
 *   { JWusers: { rows: [ {...}, {...} ] }, JWads: { rows: [...] }, ... }
 * No MySQL server involved — this is a small purpose-built tokenizer for
 * the exact `INSERT INTO \`table\` (\`col\`,...) VALUES (...),(...);`
 * shape mysqldump produces (see parseDumpRaw.js for the tokenizer itself,
 * which has been tested against the full jobswaale dump).
 * -----------------------------------------------------------------------
 */

'use strict';

const { parseDumpFile } = require('./parseDumpRaw');

function parseDump(filePath) {
  const raw = parseDumpFile(filePath); // { table: [row, row, ...] }
  const wrapped = {};
  for (const [table, rows] of Object.entries(raw)) {
    wrapped[table] = { rows };
  }
  return wrapped;
}

module.exports = { parseDump };
