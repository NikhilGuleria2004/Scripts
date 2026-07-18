#!/usr/bin/env python3
"""
Delete documents created "today" from a MongoDB database.

Uses the timestamp embedded in each document's _id (ObjectId) to determine
creation time, so it works even if your documents don't have a separate
`createdAt` field. If your collections DO have a reliable `createdAt` field,
you can switch to that instead (see USE_CREATED_AT_FIELD below).

USAGE:
    python delete_todays_data.py --uri "mongodb://localhost:27017" --db mydb
    python delete_todays_data.py --uri "..." --db mydb --execute   # actually deletes
    python delete_todays_data.py --uri "..." --db mydb --collections users,logs

By default this runs in DRY-RUN mode and only reports what would be deleted.
Pass --execute to actually perform the deletion.
"""

import argparse
from datetime import datetime, timezone, timedelta

from bson import ObjectId
from pymongo import MongoClient

# If your documents have a reliable "createdAt" datetime field, set this to
# that field name (e.g. "createdAt") to filter on it instead of ObjectId time.
USE_CREATED_AT_FIELD = None


def get_today_range(tz_offset_hours: float = 0.0):
    """Return (start, end) UTC datetimes covering 'today' in the given offset."""
    tz = timezone(timedelta(hours=tz_offset_hours))
    now_local = datetime.now(tz)
    start_local = now_local.replace(hour=0, minute=0, second=0, microsecond=0)
    end_local = start_local + timedelta(days=1)
    return start_local.astimezone(timezone.utc), end_local.astimezone(timezone.utc)


def build_query(start, end):
    if USE_CREATED_AT_FIELD:
        return {USE_CREATED_AT_FIELD: {"$gte": start, "$lt": end}}
    # Derive ObjectId bounds from the timestamp portion of _id
    start_oid = ObjectId.from_datetime(start)
    end_oid = ObjectId.from_datetime(end)
    return {"_id": {"$gte": start_oid, "$lt": end_oid}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--uri", required=True, help="MongoDB connection URI")
    parser.add_argument("--db", required=True, help="Database name")
    parser.add_argument(
        "--collections",
        help="Comma-separated collection names (default: all collections in the db)",
    )
    parser.add_argument(
        "--tz-offset",
        type=float,
        default=0.0,
        help="Hours offset from UTC to define 'today' (e.g. -5 for EST). Default 0 (UTC).",
    )
    parser.add_argument(
        "--execute",
        action="store_true",
        help="Actually perform the deletion. Without this flag, runs as a dry run.",
    )
    args = parser.parse_args()

    client = MongoClient(args.uri)
    db = client[args.db]

    if args.collections:
        collection_names = [c.strip() for c in args.collections.split(",")]
    else:
        collection_names = db.list_collection_names()

    start, end = get_today_range(args.tz_offset)
    query = build_query(start, end)

    print(f"Target database : {args.db}")
    print(f"Date window (UTC): {start.isoformat()}  to  {end.isoformat()}")
    print(f"Collections      : {collection_names}")
    print(f"Mode             : {'EXECUTE (will delete)' if args.execute else 'DRY RUN (no changes)'}")
    print("-" * 60)

    total_matched = 0
    for name in collection_names:
        coll = db[name]
        count = coll.count_documents(query)
        total_matched += count
        print(f"  {name}: {count} document(s) match")

        if args.execute and count > 0:
            result = coll.delete_many(query)
            print(f"    -> deleted {result.deleted_count} document(s)")

    print("-" * 60)
    if not args.execute:
        print(f"Dry run complete. {total_matched} document(s) would be deleted.")
        print("Re-run with --execute to actually delete them.")
    else:
        print(f"Done. {total_matched} document(s) matched and were processed.")

    client.close()


if __name__ == "__main__":
    main()