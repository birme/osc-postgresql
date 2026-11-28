#!/bin/sh

mkdir -p /tmp/health
python3 -m http.server 8080 --directory /tmp/health &

# Run the original entrypoint script. exec makes Postgres PID 1 so it receives the stop signal
# and shuts down cleanly (osaas-deploy-manager#2577).
exec /usr/local/bin/docker-entrypoint.sh "$@"