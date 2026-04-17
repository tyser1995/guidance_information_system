#!/usr/bin/env bash
# run_web.sh - Start the GIS Flutter web dev server
# Priority: port 80 -> port 8080 -> dynamic (OS-assigned)

set -euo pipefail

PREFERRED_PORTS=(80 8080)

# Returns 0 if port is free, 1 if in use
port_is_free() {
  local port=$1

  # Method 1: /dev/tcp (bash built-in, works on Linux + Git Bash)
  if (echo >/dev/tcp/127.0.0.1/"$port") 2>/dev/null; then
    return 1  # connection succeeded - something is listening - port in use
  fi

  # Method 2: ss (Linux iproute2)
  if command -v ss &>/dev/null; then
    ss -ltn 2>/dev/null | grep -q ":${port} " && return 1
  fi

  # Method 3: netstat (macOS / older Linux / Git Bash)
  if command -v netstat &>/dev/null; then
    netstat -an 2>/dev/null | grep -qE "[.:]${port} .*(LISTEN|LISTENING)" && return 1
  fi

  return 0  # assume free if no check fired
}

# Pick a port
SELECTED_PORT=""

for p in "${PREFERRED_PORTS[@]}"; do
  if port_is_free "$p"; then
    SELECTED_PORT="$p"
    break
  else
    echo "Port $p is already in use - skipping."
  fi
done

# Launch
if [ -n "$SELECTED_PORT" ]; then
  echo "Starting GIS web server on port $SELECTED_PORT ..."
  flutter run -d chrome --web-port="$SELECTED_PORT" "$@"
else
  echo "Ports 80 and 8080 are both in use - using a dynamic port."
  flutter run -d chrome "$@"
fi
