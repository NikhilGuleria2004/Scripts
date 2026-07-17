const { MongoClient } = require("mongodb");

const uri = "mongodb+srv://nikhilguleria20004_db_user:nikhil123@cluster0.lo468v5.mongodb.net/jobswaale";

async function test() {
  const client = new MongoClient(uri);

  try {
    await client.connect();
    console.log("✅ Connected successfully");

    await client.db("admin").command({ ping: 1 });
    console.log("✅ Ping successful");
  } catch (err) {
    console.error("❌ Connection failed");
    console.error(err.message);
  } finally {
    await client.close();
  }
}

test();