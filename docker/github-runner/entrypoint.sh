#!/usr/bin/env bash

set -euo pipefail
umask 077

: "${GITHUB_APP_ID:?Missing GitHub App ID}"
: "${GITHUB_INSTALLATION_ID:?Missing installation ID}"
: "${GITHUB_APP_PRIVATE_KEY:?Missing private key}"
: "${GITHUB_OWNER:?Missing GitHub owner}"
: "${GITHUB_REPO:?Missing GitHub repository}"

RUNNER_LABEL="${RUNNER_LABEL:-ilicic-ephemeral}"

cd /opt/actions-runner

base64url() {
    openssl base64 -A | tr '+/' '-_' | tr -d '='
}

KEY_FILE=$(mktemp)

trap 'rm -f "$KEY_FILE"' EXIT

printf '%s\n' "$GITHUB_APP_PRIVATE_KEY" > "$KEY_FILE"

unset GITHUB_APP_PRIVATE_KEY

NOW=$(date +%s)

HEADER=$(printf '%s' \
    '{"alg":"RS256","typ":"JWT"}' | base64url)

PAYLOAD=$(jq -nc \
    --arg iss "$GITHUB_APP_ID" \
    --argjson iat "$((NOW - 60))" \
    --argjson exp "$((NOW + 540))" \
    '{iss:$iss,iat:$iat,exp:$exp}' | base64url)

SIGNATURE=$(printf '%s' "${HEADER}.${PAYLOAD}" \
    | openssl dgst -sha256 -sign "$KEY_FILE" \
    | base64url)

JWT="${HEADER}.${PAYLOAD}.${SIGNATURE}"

rm -f "$KEY_FILE"

echo "Requesting GitHub App installation token..."

INSTALLATION_TOKEN=$(curl -fsS \
    --max-time 30 \
    -X POST \
    -H "Authorization: Bearer ${JWT}" \
    -H "Accept: application/vnd.github+json" \
    "https://api.github.com/app/installations/${GITHUB_INSTALLATION_ID}/access_tokens" \
    | jq -er '.token')

unset JWT SIGNATURE

echo "Requesting runner registration token..."

REGISTRATION_TOKEN=$(curl -fsS \
    --max-time 30 \
    -X POST \
    -H "Authorization: Bearer ${INSTALLATION_TOKEN}" \
    -H "Accept: application/vnd.github+json" \
    "https://api.github.com/repos/${GITHUB_OWNER}/${GITHUB_REPO}/actions/runners/registration-token" \
    | jq -er '.token')

# Revoke installation token after obtaining registration token.
curl -fsS \
    --max-time 30 \
    -X DELETE \
    -H "Authorization: Bearer ${INSTALLATION_TOKEN}" \
    -H "Accept: application/vnd.github+json" \
    "https://api.github.com/installation/token" \
    > /dev/null

unset INSTALLATION_TOKEN

RUNNER_NAME="ilicic-$(hostname)"

echo "Configuring ephemeral runner: ${RUNNER_NAME}"

./config.sh \
    --url "https://github.com/${GITHUB_OWNER}/${GITHUB_REPO}" \
    --token "$REGISTRATION_TOKEN" \
    --name "$RUNNER_NAME" \
    --labels "$RUNNER_LABEL" \
    --work "_work" \
    --ephemeral \
    --unattended \
    --disableupdate

unset REGISTRATION_TOKEN

echo "Starting ephemeral runner..."

exec ./run.sh
