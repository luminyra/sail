#!/bin/sh
# Runs sail's end-to-end tests against real ward, pier and lark: builds the
# three from the Luminyra workspace (the parent of this repository), starts
# PostgreSQL, Redis, NATS, Mailpit and an S3 store (SeaweedFS) with Docker Compose, configures a ward
# app, and runs `dart test -t e2e`. Needs Go, Docker, OpenSSL, curl and jq.
# KEEP=1 leaves everything running.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
ws=${LUMINYRA_WORKSPACE:-$(cd "$root/.." && pwd)}
state=$root/e2e/.state
mkdir -p "$state"
compose="docker compose -f $root/e2e/compose.yaml"

pids=""
cleanup() {
  if [ "${KEEP:-}" = 1 ]; then echo "KEEP=1: ward, pier and lark run as processes$pids; state in $state"; return; fi
  for p in $pids; do kill "$p" 2>/dev/null || true; done
  $compose down -v >/dev/null 2>&1 || true
}
trap cleanup EXIT INT TERM

$compose down -v >/dev/null 2>&1 || true
$compose up -d --wait
curl -fsS -X PUT http://127.0.0.1:19000/lark >/dev/null

for app in ward pier lark; do
  echo "building $app"
  # GOWORK=off builds each against its released dependencies; set
  # E2E_GOWORK to a go.work to test unreleased changes.
  (cd "$ws/$app" && GOWORK=${E2E_GOWORK:-off} go build -o "$state/$app" "./cmd/$app")
done

ward=http://127.0.0.1:18080
admin_token=$(openssl rand -hex 32)
openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-256 -out "$state/signing.pem" 2>/dev/null
{
  echo "issuer = \"$ward\""
  echo "admin_token = \"$admin_token\""
  echo "database = { url = 'postgres://sail@127.0.0.1:15432/ward?sslmode=disable', password = 'sail' }"
  echo "redis = { url = 'redis://127.0.0.1:16379/0' }"
  echo "http = { addr = '127.0.0.1:18080' }"
  echo "grpc = { addr = '127.0.0.1:19090' }"
  echo "internal = { addr = '127.0.0.1:19100' }"
  echo "smtp = { addr = '127.0.0.1:11025', security = 'none', from = 'Ward <no-reply@example.test>' }"
  echo "factors = { encryption_keys = '$(openssl rand -base64 32)' }"
  echo "nats = { url = 'nats://127.0.0.1:14222' }"
  echo "log = { level = 'warn', format = 'text' }"
  echo "[tokens]"
  echo "signing_keys = '''"
  cat "$state/signing.pem"
  echo "'''"
} > "$state/ward.toml"

wait_up() { # url name
  i=0
  until curl -fsS "$1" >/dev/null 2>&1; do
    i=$((i + 1))
    if [ $i -gt 120 ]; then echo "$2 did not start; its log:"; tail -50 "$state/$2.log"; exit 1; fi
    sleep 0.5
  done
}

"$state/ward" -config "$state/ward.toml" >"$state/ward.log" 2>&1 &
pids="$pids $!"
wait_up http://127.0.0.1:19100/readyz ward

adm() { curl -fsS -H "Authorization: Bearer $admin_token" -H 'Content-Type: application/json' "$@"; }
app=$(adm -d '{"name":"sail e2e"}' "$ward/v1/apps" | jq -r .appId)
adm -d '{"identifiers":["username","email"]}' "$ward/v1/apps/$app:setSignUp" >/dev/null
sk=$(adm -d '{}' "$ward/v1/apps/$app/secretKeys" | jq -r .secret)

cat > "$state/lark.toml" <<TOML
apps = [{ id = "$app", secret_key = "$sk" }]
auth = { issuer = "$ward", jwks = { allow_http = true } }
ward = { address = "127.0.0.1:19090", insecure = true }
database = { url = 'postgres://sail@127.0.0.1:15432/lark?sslmode=disable', password = 'sail' }
nats = { url = 'nats://127.0.0.1:14222' }
http = { addr = '127.0.0.1:18081' }
grpc = { addr = '127.0.0.1:19091' }
storage = { endpoint = "http://127.0.0.1:19000", bucket = "lark", access_key_id = "sail", secret_access_key = "sail-secret", path_style = true }
internal = { addr = '127.0.0.1:19101' }
log = { level = 'warn', format = 'text' }
TOML

cat > "$state/pier.toml" <<TOML
node = "pier-e2e"
listen = { tcp = '127.0.0.1:17000', ws = '127.0.0.1:17001' }
auth = { issuer = "$ward", apps = ["$app"], jwks = { allow_http = true } }
nats = { url = 'nats://127.0.0.1:14222' }
services = [{ id = 1, name = "chat", subject = "chat", timeout = "5s" }]
limits = { rate = 0 }
admin = { address = '127.0.0.1:19901' }
log = { level = 'warn', format = 'text' }
TOML

"$state/lark" -config "$state/lark.toml" >"$state/lark.log" 2>&1 &
pids="$pids $!"
wait_up http://127.0.0.1:19101/readyz lark
"$state/pier" -config "$state/pier.toml" >"$state/pier.log" 2>&1 &
pids="$pids $!"
wait_up http://127.0.0.1:19901/readyz pier

cd "$root/packages/sail"
SAIL_E2E_WARD=$ward SAIL_E2E_APP=$app \
SAIL_E2E_PIER_TCP=tcp://127.0.0.1:17000 SAIL_E2E_PIER_WS=ws://127.0.0.1:17001/ \
SAIL_E2E_LARK=http://127.0.0.1:18081 \
  dart test -t e2e --run-skipped -r expanded "$@"
