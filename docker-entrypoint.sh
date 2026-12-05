#!/bin/sh
# Creates/updates the SQLite schema on the persistent volume, seeds the
# database the first time only, then starts the app.
set -e

DB_FILE="${DATABASE_URL#file:}"
FIRST_RUN=0
[ -f "$DB_FILE" ] || FIRST_RUN=1

npx prisma db push --skip-generate

if [ "$FIRST_RUN" = "1" ]; then
  echo "First run: seeding database"
  npm run db:seed
fi

exec npm run start
