#!/bin/sh
# Start Quickly on PaaS hosts (Render, Railway) that assign a dynamic $PORT.
# Falls back to 8000 for local use. The Dockerfile CMD hardcodes port 8000,
# which PaaS hosts reject, so both render.yaml and railway.json use this.
exec uvicorn app.main:app --host 0.0.0.0 --port "${PORT:-8000}"
