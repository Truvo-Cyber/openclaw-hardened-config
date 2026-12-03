#!/bin/bash
# Wrapper that exports the Google credentials before starting OpenClaw.
# Reason: OpenClaw silently drops GOOGLE_APPLICATION_CREDENTIALS from env.vars (seen on 2026.10.7).
# Keep this file at mode 0700 and the key file at 0600.
set -euo pipefail
export GOOGLE_APPLICATION_CREDENTIALS=~/.openclaw-secrets/openclaw-sa.json
export GOOGLE_CLOUD_PROJECT=<your-project-id>
export GOOGLE_CLOUD_LOCATION=global
exec ~/.npm-global/bin/openclaw "$@"
