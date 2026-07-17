/**
 * sqlDumpParser.js
 * -----------------------------------------------------------------------
 * Parses a raw mysqldump-style .sql file directly and returns
 * { tableName: [ {col: value, ...}, ... ] } for every INSERT statement
 * found — no MySQL server required.
 *
 * This only needs to understand the small slice of SQL that mysqldump
 * actually produces (`INSERT INTO \`table\` (\`col\`,...) VALUES (...),(...);`),
 * so it's a purpose-built tokenizer rather than a general SQL parser.
 * Handles quoted strings, backslash escapes, NULL, numbers, and negative
 * numbers correctly (tested against the jobswaale dump).
 * -----------------------------------------------------------------------
 */

'use strict';

const fs = require('fs');

// Split a `(a, 'b', NULL, 3.14),(...),(...)` blob into individual
// "(...)" tuple strings, respecting quotes/escapes so commas and
// parentheses *inside* string values don't break the split.
function splitTopLevelTuples(valuesStr) {
  const tuples = [];
  let depth = 0;
  let buf = '';
  let inStr = false;
  let quoteChar = '';

  for (let i = 0; i < valuesStr.length; i++) {
    const c = valuesStr[i];
    if (inStr) {
      buf += c;
      if (c === '\\' && i + 1 < valuesStr.length) {
        buf += valuesStr[i + 1];
        i++;
        continue;
      }
      if (c === quoteChar) inStr = false;
      continue;
    }
    if (c === "'" || c === '"') {
      inStr = true;
      quoteChar = c;
      buf += c;
    } else if (c === '(') {
      depth++;
      buf += c;
    } else if (c === ')') {
      depth--;
      buf += c;
      if (depth === 0) {
        tuples.push(buf);
        buf = '';
      }
    } else if (depth > 0) {
      buf += c;
    }
  }
  return tuples;
}

// Split one "(a, 'b', NULL, 3.14)" tuple string into an array of raw
// SQL-literal strings (still unparsed, e.g. "'b'" not "b").
function splitTupleFields(tupleStr) {
  const inner = tupleStr.slice(1, -1); // drop outer parens
  const fields = [];
  let depth = 0;
  let buf = '';
  let inStr = false;
  let quoteChar = '';

  for (let i = 0; i < inner.length; i++) {
    const c = inner[i];
    if (inStr) {
      buf += c;
      if (c === '\\' && i + 1 < inner.length) {
        buf += inner[i + 1];
        i++;
        continue;
      }
      if (c === quoteChar) inStr = false;
      continue;
    }
    if (c === "'" || c === '"') {
      inStr = true;
      quoteChar = c;
      buf += c;
    } else if (c === '(') {
      depth++;
      buf += c;
    } else if (c === ')') {
      depth--;
      buf += c;
    } else if (c === ',' && depth === 0) {
      fields.push(buf);
      buf = '';
    } else {
      buf += c;
    }
  }
  if (buf.length) fields.push(buf);
  return fields.map((f) => f.trim());
}

// Turn a single raw SQL literal into a JS value (mirrors what a MySQL
// driver would hand back): quoted strings are unescaped, NULL -> null,
// bare numbers -> Number, everything else passed through as a string.
function parseLiteral(raw) {
  if (raw === 'NULL') return null;
  if (raw.length >= 2 && (raw[0] === "'" || raw[0] === '"')) {
    const q = raw[0];
    const body = raw.slice(1, -1);
    let out = '';
    for (let i = 0; i < body.length; i++) {
      const c = body[i];
      if (c === '\\' && i + 1 < body.length) {
        const next = body[i + 1];
        const map = { n: '\n', r: '\r', t: '\t', '0': '\0', b: '\b', Z: '\x1a' };
        out += next in map ? map[next] : next; // \' \" \\ \% \_ etc. -> literal char
        i++;
      } else if (c === q && body[i + 1] === q) {
        // doubled quote e.g. '' inside a '...' string
        out += q;
        i++;
      } else {
        out += c;
      }
    }
    return out;
  }
  if (/^-?\d+$/.test(raw)) return parseInt(raw, 10);
  if (/^-?\d+\.\d+$/.test(raw)) return parseFloat(raw);
  return raw; // fallback: leave as-is (e.g. hex literals, bit literals — rare in this dump)
}

/**
 * Parse a raw mysqldump SQL string and return { table: [rowObj, ...] }.
 * @param {string} sql full dump text
 * @param {string[]} [onlyTables] optional allow-list, skip everything else
 */
function parseDump(sql, onlyTables) {
  const wanted = onlyTables ? new Set(onlyTables) : null;
  const result = {};

  // One statement at a time: INSERT INTO `table` (`c1`,`c2`,...) VALUES (...),(...);
  const insertPattern = /INSERT INTO `(\w+)`\s*\(([^)]*)\)\s*VALUES\s*([\s\S]*?);\r?\n/g;
  let m;
  while ((m = insertPattern.exec(sql)) !== null) {
    const [, table, colList, valuesBlob] = m;
    if (wanted && !wanted.has(table)) continue;

    const columns = colList.split(',').map((c) => c.trim().replace(/`/g, ''));
    if (!result[table]) result[table] = [];

    const tuples = splitTopLevelTuples(valuesBlob);
    for (const t of tuples) {
      const fields = splitTupleFields(t);
      const row = {};
      columns.forEach((col, idx) => {
        row[col] = idx < fields.length ? parseLiteral(fields[idx]) : null;
      });
      result[table].push(row);
    }
  }
  return result;
}

function parseDumpFile(filePath, onlyTables) {
  const sql = fs.readFileSync(filePath, 'utf8');
  return parseDump(sql, onlyTables);
}

module.exports = { parseDump, parseDumpFile, splitTopLevelTuples, splitTupleFields, parseLiteral };
