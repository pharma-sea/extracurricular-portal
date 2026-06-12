#!/bin/bash
# Run database initialization if needed (only for SQLite with volume)
if [ -f /data/activities.db ]; then
    echo "Database already exists, skipping init."
else
    echo "Initializing database..."
    python init_db.py
fi
exec gunicorn app:app