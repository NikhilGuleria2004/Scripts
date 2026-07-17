/**
 * diagnoseMongo.js
 * -----------------------------------------------------------------------
 * Standalone connection test using the MongoDB driver directly (the same
 * one Mongoose uses under the hood), with verbose event logging. Doesn't
 * need mongosh - just Node + the `mongodb` package, which you already
 * have installed as a dependency of mongoose.
 *
 * Usage:
 *   node diagnoseMongo.js "mongodb+srv://user:pass@cluster0.lo468v5.mongodb.net/jobswaale"
 * or set MONGO_URI in your .env and just run:
 *   node diagnoseMongo.js
 * -----------------------------------------------------------------------
 */

require('dotenv').config();
const { MongoClient } = require('mongodb');

const uri = process.argv[2] || process.env.MONGO_URI;
if (!uri) {
  console.error('No URI given. Pass it as an argument or set MONGO_URI in .env.');
  process.exit(1);
}

console.log('Attempting connection to:', uri.replace(/\/\/[^@]+@/, '//***:***@'));

const client = new MongoClient(uri, {
  serverSelectionTimeoutMS: 15000,
  monitorCommands: true
});

client.on('serverHeartbeatSucceeded', (e) => {
  console.log(`  ✓ heartbeat OK: ${e.connectionId}`);
});
client.on('serverHeartbeatFailed', (e) => {
  console.log(`  ✗ heartbeat FAILED: ${JSON.stringify(e.failure && e.failure.message)}`);
});
client.on('topologyDescriptionChanged', (e) => {
  const servers = [...e.newDescription.servers.values()].map(
    (s) => `${s.address} [${s.type}]${s.error ? ' ERROR: ' + s.error.message : ''}`
  );
  console.log('  topology update:\n    ' + servers.join('\n    '));
});

async function main() {
  try {
    await client.connect();
    console.log('\n✓ Connected successfully.');

    const admin = client.db().admin();
    const info = await admin.serverStatus().catch(() => null);
    if (info) console.log('✓ serverStatus reachable, host:', info.host);

    const dbName = client.db().databaseName;
    console.log(`\nChecking database "${dbName}"...`);
    const collections = await client.db().listCollections().toArray();
    console.log(`✓ Can list collections (${collections.length} found):`, collections.map((c) => c.name).join(', ') || '(none yet)');

    console.log('\nEverything works - the issue is likely specific to how Mongoose/migrate.js is configured, not raw connectivity.');
  } catch (err) {
    console.error('\n✗ Connection failed with:');
    console.error(err);
  } finally {
    await client.close().catch(() => {});
  }
}

main();