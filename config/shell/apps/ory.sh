alias ory='ory --format json-pretty'

function export-mcp-client() {
  ory get oauth2-client "$1" --format json |
    jq 'del(.client_id, .client_secret, .client_secret_expires_at, .created_at, .updated_at, .jwks)' \
      >"$2-client.json"
}

function export-mcp-clients() {
  if [[ $# -lt 2 ]]; then
    echo "usage: export-mcp-clients <output-file> <clientId...>" >&2
    return 1
  fi

  local output="$1"
  shift
  local total=$#
  local id client

  for id in "$@"; do
    if client=$(ory get oauth2-client "$id" --format json 2>/dev/null); then
      printf '%s' "$client" | jq -c 'del(.client_id, .client_secret, .client_secret_expires_at, .created_at, .updated_at, .jwks)'
    else
      echo "skipped $id (not found or request failed)" >&2
    fi
  done |
    jq -s '.' >"$output"

  echo "wrote $(jq 'length' "$output") of $total clients to $output" >&2
}

function export-company-mcp-clients() {
  if [[ -z "$1" ]]; then
    echo "usage: export-company-mcp-clients <companyEntityId> [output-file]" >&2
    return 1
  fi

  local owner="company:$1"
  local output="${2:-$1-clients.json}"
  local -a page_args=()
  local page

  while :; do
    page=$(ory list oauth2-clients --format json --page-size 250 "${page_args[@]}") || return 1
    printf '%s' "$page" | jq -c --arg owner "$owner" '.items[] | select(.owner == $owner)'
    [[ "$(printf '%s' "$page" | jq -r '.is_last_page')" == "true" ]] && break
    page_args=(--page-token "$(printf '%s' "$page" | jq -r '.next_page_token')")
  done |
    jq -s 'map(del(.client_id, .client_secret, .client_secret_expires_at, .created_at, .updated_at, .jwks))' \
      >"$output"

  echo "wrote $(jq 'length' "$output") clients for $owner to $output" >&2
}
