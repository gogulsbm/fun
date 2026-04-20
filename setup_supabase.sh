#!/bin/bash
set -e

PROJECT_HOST="db.dxpajeaqaaorwezpgchk.supabase.co"
PROJECT_USER="postgres"
PROJECT_DB="postgres"
PROJECT_PORT="5432"

echo "Connecting to Supabase project: dxpajeaqaaorwezpgchk"
read -s -p "Enter your Supabase database password: " PGPASSWORD
echo ""
export PGPASSWORD

psql "postgresql://${PROJECT_USER}@${PROJECT_HOST}:${PROJECT_PORT}/${PROJECT_DB}" \
    -f supabase/migrations/20260420000001_init.sql

unset PGPASSWORD
echo "Done! Check your Supabase dashboard to see the inserted data."
