#!/usr/bin/env bash

CONTAINER_NAME=drawio
URL=https://localhost:8443

# Start container only if not already running
if ! podman ps -q -f name="^${CONTAINER_NAME}$" | grep -q .; then
  if ! podman run -d --rm --name "$CONTAINER_NAME" \
    --publish 8080:8080 --publish 8443:8443 \
    docker.io/jgraph/drawio 2>/dev/null; then
    # Start failed (e.g. name in use, port in use) — assume something is already serving
    :
  fi
fi

# Wait for server to be ready (handles both newly started and already-running)
for i in $(seq 1 30); do
  if curl -k -s -o /dev/null -w '%{http_code}' "$URL" 2>/dev/null | grep -qE '200|301|302'; then
    break
  fi
  sleep 1
done

xdg-open "$URL"
