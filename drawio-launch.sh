#!/usr/bin/env bash

URL=https://localhost:8443
SERVICE=drawio-container

# Start the user systemd service (runs the container); ignore if already active
systemctl --user start "$SERVICE" 2>/dev/null || true

# Wait for server to be ready
for i in $(seq 1 30); do
  if curl -k -s -o /dev/null -w '%{http_code}' "$URL" 2>/dev/null | grep -qE '200|301|302'; then
    break
  fi
  sleep 1
done

xdg-open "$URL"
