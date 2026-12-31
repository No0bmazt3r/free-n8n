#!/bin/sh
set -e

# Admin account: n8n creates or updates the owner from these on every start.
N8N_INSTANCE_OWNER_PASSWORD_HASH=$(node /scripts/hash-password.js)
export N8N_INSTANCE_OWNER_PASSWORD_HASH
export N8N_INSTANCE_OWNER_MANAGED_BY_ENV=true
export N8N_INSTANCE_OWNER_EMAIL="$ADMIN_EMAIL"
export N8N_INSTANCE_OWNER_FIRST_NAME=Admin
export N8N_INSTANCE_OWNER_LAST_NAME=User
unset ADMIN_PASSWORD

# Public URL: ask ngrok for it so webhooks and OAuth callbacks use it.
if [ -n "$NGROK_ENABLED" ]; then
  echo "Waiting for ngrok..."
  for _ in $(seq 1 15); do
    N8N_WEBHOOK_URL=$(timeout 2 wget -qO- http://ngrok:4040/api/tunnels 2>/dev/null |
      sed -n 's/.*"public_url":"\([^"]*\)".*/\1/p') || true
    [ -n "$N8N_WEBHOOK_URL" ] && break
    sleep 1
  done
fi

if [ -n "$N8N_WEBHOOK_URL" ]; then
  export N8N_WEBHOOK_URL
  echo "Public URL: $N8N_WEBHOOK_URL"
elif [ -n "$NGROK_ENABLED" ]; then
  unset N8N_WEBHOOK_URL
  echo "WARNING: ngrok gave no public URL, continuing local-only. Run: docker compose logs ngrok"
else
  echo "No NGROK_AUTHTOKEN: local-only, no public URL"
fi
echo "Local URL: http://localhost:5678 (sign in as $ADMIN_EMAIL)"

exec n8n start
