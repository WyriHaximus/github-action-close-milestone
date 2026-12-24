#!/bin/bash

set -eo pipefail

# The runner passes inputs as-is, so a block scalar or an expression output can end in a newline. Unquoted, the old
# script dropped that whitespace through word splitting. Trim the ends to keep accepting values like "42\n".
trim() {
  local value="${1#"${1%%[![:space:]]*}"}"
  printf '%s' "${value%"${value##*[![:space:]]}"}"
}
INPUT_NUMBER="$(trim "${INPUT_NUMBER}")"
INPUT_FAILONERROR="$(trim "${INPUT_FAILONERROR}")"

if [ -z "${GITHUB_REPOSITORY}" ] ; then
  echo -e "\033[31mRepository cannot be empty\033[0m"
  exit 1
fi

if [ -z "${INPUT_NUMBER}" ] ; then
  echo -e "\033[31mMilestone number cannot be empty\033[0m"
  exit 1
fi

response="$(mktemp)"

# No --fail: like before, an HTTP error response doesn't fail the step unless failOnError is "true".
# Network errors (DNS, connection refused, TLS) still make curl, and so the step, fail.
status="$(curl --request PATCH \
  --url "${GITHUB_API_URL:-https://api.github.com}/repos/${GITHUB_REPOSITORY}/milestones/${INPUT_NUMBER}" \
  --header "Authorization: Bearer ${GITHUB_TOKEN}" \
  --header 'Content-Type: application/json' \
  --data '{"state":"closed"}' \
  --silent --show-error \
  --output "${response}" \
  --write-out '%{http_code}')"

cat "${response}"
echo

if [ "${status}" -lt 200 ] || [ "${status}" -gt 299 ] ; then
  echo "::warning::Closing milestone ${INPUT_NUMBER} of ${GITHUB_REPOSITORY} failed: HTTP ${status}"
  if [ "${INPUT_FAILONERROR}" = "true" ] ; then
    exit 1
  fi
fi
