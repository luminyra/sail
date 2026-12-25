#!/bin/sh
# Runs sail's end-to-end tests against the real services behind a real quay,
# as an app meets them in production: every request of the tests goes to
# quay, which tells the services apart by a prefix of the path and rewrites
# it, checks ward's tokens, and refuses old clients.
#
#   http://localhost:18000        ward, on a host of its own
#   http://127.0.0.1:18000/lark   lark; and so /till, /bell, /mast,
#                                 /crate/v1/files, /murmur/v1/feed and /ward
#   ws://127.0.0.1:18000/pier     pier; and over TCP at 127.0.0.1:17000
#
# Builds quay, ward, pier, lark, till (with its fakes of Stripe and the App
# Store), bell, mast, crate and murmur from the Luminyra workspace, the parent of this repository or
# LUMINYRA_WORKSPACE. PostgreSQL, Redis, NATS, Mailpit and an S3 store
# (SeaweedFS) run with Docker Compose. With E2E_LOCAL=1 it needs no Docker:
# PostgreSQL (its programs on PATH or in PG_BIN) and nats-server run as
# processes with their data under e2e/.state, and tool/s3_stand_in.dart
# stands in for the store.
#
# Needs Go, OpenSSL, curl, jq and Dart. KEEP=1 leaves everything running.
# E2E_WEB=1 also runs the tests of a page in Chrome. Other arguments go to
# `dart test`.
#
# GOWORK=off builds each service against its released dependencies. For
# unreleased changes, E2E_GOWORK names a go.work, and E2E_GOWORK_<name> one for
# a service that it does not list; without either, the tests of a
# service that does not build so, being unreleased itself, are left out, which
# the script says; a service whose source is
# elsewhere, such as an export of a release, is named by E2E_SRC_<name>, as in
# E2E_SRC_ward=/tmp/ward, and is built with its released dependencies.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
ws=${LUMINYRA_WORKSPACE:-$(cd "$root/.." && pwd)}
state=$root/e2e/.state
mkdir -p "$state"
compose="docker compose -f $root/e2e/compose.yaml"
local=${E2E_LOCAL:-}

pids=""
cleanup() {
  if [ "${KEEP:-}" = 1 ]; then echo "KEEP=1: everything still runs, as processes$pids; state in $state"; return; fi
  for p in $pids; do kill "$p" 2>/dev/null || true; done
  if [ -n "$local" ]; then
    if [ -f "$state/pg/postmaster.pid" ]; then "$pg/pg_ctl" -D "$state/pg" -m immediate stop >/dev/null 2>&1 || true; fi
    rm -rf "$state/pg" "$state/nats"
  else
    $compose down -v >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT
trap 'exit 130' INT TERM

wait_up() { # url name
  i=0
  until curl -fsS -o /dev/null "$1" 2>/dev/null; do
    i=$((i + 1))
    if [ $i -gt 120 ]; then echo "$2 did not start; its log:"; tail -50 "$state/$2.log"; exit 1; fi
    sleep 0.5
  done
}

# start name command...
start() {
  name=$1
  shift
  "$@" >"$state/$name.log" 2>&1 &
  pids="$pids $!"
}

build() { # name package
  eval "src=\${E2E_SRC_$1:-} work=\${E2E_GOWORK_$1:-${E2E_GOWORK:-off}}"
  echo "building $(basename "$2")"
  if [ -n "$src" ]; then
    (cd "$src" && GOWORK=off go build -o "$state/$(basename "$2")" "$2")
  else
    (cd -P "$ws/$1" && GOWORK=$work go build -o "$state/$(basename "$2")" "$2")
  fi
}
for app in ward pier lark till bell mast quay; do build $app ./cmd/$app; done
build till ./cmd/stripe-fake
# optional name package: whether it was built. A failure counts unless it may
# come from modules that are not released.
optional() {
  eval "src=\${E2E_SRC_$1:-} work=\${E2E_GOWORK_$1:-${E2E_GOWORK:-}}"
  dir=${src:-$ws/$1}
  if [ ! -d "$dir/$2" ]; then echo "$1 has no $2: its tests are left out"; return 1; fi
  if [ -n "$src$work" ]; then build "$1" "$2" || exit 1; return 0; fi
  build "$1" "$2" 2>/dev/null || { echo "$1 does not build against released modules: its tests are left out"; return 1; }
}
crate="" murmur="" appstore=""
if optional crate ./cmd/crate; then crate=1; fi
if optional murmur ./cmd/murmur; then murmur=1; fi
if optional till ./cmd/appstore-fake; then appstore=1; fi

if [ -n "$local" ]; then
  pg=${PG_BIN:-$(dirname "$(command -v postgres || echo /opt/homebrew/opt/postgresql@17/bin/postgres)")}
  rm -rf "$state/pg" "$state/nats"
  "$pg/initdb" -D "$state/pg" -U sail -A trust -E UTF8 --no-sync >/dev/null
  # On TCP alone: a path of e2e/.state may be too long for a socket.
  "$pg/pg_ctl" -D "$state/pg" -l "$state/postgres.log" -w \
    -o "-c listen_addresses=127.0.0.1 -c port=15432 -c unix_socket_directories= -c fsync=off -c max_connections=200" start >/dev/null
  "$pg/createdb" -h 127.0.0.1 -p 15432 -U sail ward
  "$pg/psql" -q -h 127.0.0.1 -p 15432 -U sail -d ward -f "$root/e2e/initdb.sql"
  start nats nats-server -a 127.0.0.1 -p 14222 -m 18222 -js -sd "$state/nats"
  wait_up http://127.0.0.1:18222/healthz nats
  start s3 dart "$root/tool/s3_stand_in.dart" 19000
  redis=""
else
  $compose down -v >/dev/null 2>&1 || true
  $compose up -d --wait
  redis="redis = { url = 'redis://127.0.0.1:16379/0' }"
fi
i=0
until curl -fsS -X PUT -d '' http://127.0.0.1:19000/files >/dev/null 2>&1 &&
  curl -fsS -X PUT -d '' http://127.0.0.1:19000/lark >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -lt 60 ] || { echo "the store did not start"; exit 1; }; sleep 0.5
done

random() { openssl rand -hex 24; }
db() { echo "database = { url = 'postgres://sail@127.0.0.1:15432/$1?sslmode=disable', password = 'sail' }"; }
issuer=http://localhost:18000 # ward as the world knows it
jwks=http://127.0.0.1:18080/.well-known/jwks.json
identity=$(openssl rand -base64 48 | tr -d '\n')
logs="log = { level = 'warn', format = 'text' }"

admin_token=$(random)$(random)
openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-256 -out "$state/signing.pem" 2>/dev/null
cat > "$state/ward.toml" <<TOML
issuer = "$issuer"
admin_token = "$admin_token"
$(db ward)
$redis
http = { addr = '127.0.0.1:18080', trusted_proxies = ['127.0.0.1/32'] }
grpc = { addr = '127.0.0.1:19090' }
internal = { addr = '127.0.0.1:19100' }
smtp = { addr = '127.0.0.1:11025', security = 'none', from = 'Ward <no-reply@example.test>' }
factors = { encryption_keys = '$(openssl rand -base64 32)' }
nats = { url = 'nats://127.0.0.1:14222' }
# The tests are one address.
rate_limits = { client_ip = '6000/1m burst=1000' }
$logs
[tokens]
signing_keys = '''
$(cat "$state/signing.pem")
'''
TOML
start ward "$state/ward" -config "$state/ward.toml"
wait_up http://127.0.0.1:19100/readyz ward

ward=http://127.0.0.1:18080
adm() { curl -fsS -H "Authorization: Bearer $admin_token" -H 'Content-Type: application/json' "$@"; }
app=$(adm -d '{"name":"sail e2e"}' "$ward/v1/apps" | jq -r .appId)
adm -d '{"identifiers":["username","email"]}' "$ward/v1/apps/$app:setSignUp" >/dev/null
sk=$(adm -d '{}' "$ward/v1/apps/$app/secretKeys" | jq -r .secret)
# lark takes reports only where somebody can sign in to read them.
console=$(adm -d '{"name":"sail e2e console"}' "$ward/v1/apps" | jq -r .appId)
bell_key=bk_$(random)
operator=mo_$(random)

cat > "$state/lark.toml" <<TOML
apps = [{ id = "$app", secret_key = "$sk", reports = true }]
console = { app = "$console" }
auth = { issuer = "$issuer", jwks_url = "$jwks", jwks = { allow_http = true }, gateway_secrets = ["$identity"] }
ward = { address = "127.0.0.1:19090", insecure = true }
$(db lark)
nats = { url = 'nats://127.0.0.1:14222' }
http = { addr = '127.0.0.1:18081' }
grpc = { addr = '127.0.0.1:19091' }
storage = { endpoint = "http://127.0.0.1:19000", bucket = "lark", access_key_id = "sail", secret_access_key = "sail-secret", path_style = true }
internal = { addr = '127.0.0.1:19101' }
search = { enabled = true }
reactions = { enabled = true }
limits = { send_rate = 1000 }
$logs
TOML

cat > "$state/pier.toml" <<TOML
node = "pier-e2e"
listen = { tcp = '127.0.0.1:17002', ws = '127.0.0.1:17001', allowed_origins = ["*"] }
auth = { issuer = "$issuer", jwks_url = "$jwks", apps = ["$app"], jwks = { allow_http = true }, identity = { secret = "$identity" } }
nats = { url = 'nats://127.0.0.1:14222' }
services = [{ id = 1, name = "chat", subject = "chat", timeout = "5s" }]
limits = { rate = 0 }
admin = { address = '127.0.0.1:19901' }
$logs
TOML

store="" app_store="" pack_products="" plans=""
if [ -n "$appstore" ]; then
  start appstore "$state/appstore-fake" -addr 127.0.0.1:17113 -public-url http://127.0.0.1:17113 \
    -keys-dir "$state/appstore" -notify-url http://127.0.0.1:18082/appstore/notify \
    -product points.1000=1990:USD -product pro.month=9990:USD:720h
  wait_up http://127.0.0.1:17113/healthz appstore
  store=$(cat "$state/appstore/till.toml")
  # The bundle and the group of the fake, as it says itself.
  app_store=$(sed -n 's/^# *\(appstore = .*\)$/\1/p' "$state/appstore/till.toml")
  pack_products='appstore_products = ["points.1000"]'
  plans='[[apps.plans]]
id = "pro-monthly"
name = "Pro"
user_selectable = true
appstore_products = ["pro.month"]'
fi

# till and bell keep their apps in their databases, where an operator sets them
# up in the console. Here till import and bell import put them there, from the
# files that held them before.
cat > "$state/till.toml" <<TOML
secrets = { key = "$(openssl rand -base64 32)" }
# Of the fakes, which are on this machine.
channels = { allow_networks = ["127.0.0.0/8"] }
http = { addr = '127.0.0.1:18082' }
grpc = { addr = '127.0.0.1:19092' }
internal = { addr = '127.0.0.1:19102' }
auth = { issuer = "$issuer", jwks_url = "$jwks", jwks = { allow_http = true }, gateway_secrets = ["$identity"] }
payments = { currencies = ["usd"] }
push = { enabled = true, nats = { url = 'nats://127.0.0.1:14222' } }
$(db till)
$logs
TOML
cat > "$state/till-apps.toml" <<TOML
stripe = { base_url = "http://127.0.0.1:17111", secret_key = "sk_test_fake", webhook_secrets = ["whsec_local"] }
$store
[[apps]]
id = "$app"
keys = ["till_sk_$(random)"]
top_up = { currencies = ["usd"], min = 100, max = 50000 }
$app_store
$plans
[[apps.packs]]
id = "small"
name = "Small"
amount = 600
currency = "USD"
credit = 1000
credit_currency = "PTS"
user_selectable = true
$pack_products
TOML

mkdir -p "$state/templates"
echo '[order.shipped]
inbox = { title = "Order {order} shipped", body = "It is on its way." }' > "$state/templates/en.toml"
cat > "$state/bell.toml" <<TOML
secrets = { key = "$(openssl rand -base64 32)" }
http = { addr = '127.0.0.1:18083' }
grpc = { addr = '127.0.0.1:19093' }
internal = { addr = '127.0.0.1:19103' }
auth = { issuer = "$issuer", jwks_url = "$jwks", jwks = { allow_http = true }, gateway_secrets = ["$identity"] }
ward = { address = "127.0.0.1:19090", insecure = true }
$(db bell)
nats = { url = 'nats://127.0.0.1:14222' }
$logs
TOML
cat > "$state/bell-apps.toml" <<TOML
apps = [{ id = "$app", keys = ["$bell_key"], secret_key = "$sk" }]
[templates]
dir = "$state/templates"
default_locale = "en"
categories = [{ name = "orders" }]
list = [{ name = "order.shipped", category = "orders", channels = ["inbox"] }]
TOML

cat > "$state/mast.toml" <<TOML
node_id = 1
http = { addr = '127.0.0.1:18084', trusted_proxies = ['127.0.0.0/8'] } # quay
grpc = { addr = '127.0.0.1:19094' }
internal = { addr = '127.0.0.1:19104' }
operators = { e2e = "$operator" }
apps = [{ id = "$app", keys = ["mk_$(random)"] }]
auth = { issuer = "$issuer", jwks_url = "$jwks" }
$(db mast)
$logs
TOML

cat > "$state/crate.toml" <<TOML
http = { addr = '127.0.0.1:18085' }
grpc = { addr = '127.0.0.1:19095' }
internal = { addr = '127.0.0.1:19105' }
auth = { issuer = "$issuer", jwks_url = "$jwks", jwks = { allow_http = true }, gateway_secrets = ["$identity"] }
storage = { endpoint = "http://127.0.0.1:19000", bucket = "files", access_key_id = "sail", secret_access_key = "sail-secret", path_style = true }
# Parts as small as S3 takes them, so that a file of a few has several.
upload = { single_up_to = 5242880, part_size = 5242880 }
$(db crate)
$logs
[[apps]]
id = "$app"
keys = ["crate_sk_$(random)"]
limits = { daily_uploads = 1000, daily_bytes = 1073741824 }
[[apps.purposes]]
name = "picture"
uploaders = ["users"]
downloads = "app"
types = { "image/png" = 104857600 }
[[apps.purposes]]
name = "contract"
uploaders = ["users"]
downloads = "backend"
types = { "application/pdf" = 1048576 }
TOML

cat > "$state/murmur.toml" <<TOML
http = { addr = '127.0.0.1:18086' }
grpc = { addr = '127.0.0.1:19096' }
internal = { addr = '127.0.0.1:19106' }
auth = { issuer = "$issuer", jwks_url = "$jwks", jwks = { allow_http = true }, gateway_secrets = ["$identity"] }
nats = { url = 'nats://127.0.0.1:14222' }
$(db murmur)
$logs
[[apps]]
id = "$app"
keys = ["murmur_sk_$(random)"]
subscriptions = "users"
attachment_prefix = "{author}/"
reactions = [{ name = "like" }, { name = "save", private = true }]
reports = { enabled = true, kinds = ["spam", "other"] }
TOML

# route name address auth plugins [path]: what is under the path alone, all of
# the service without one.
route() {
  cat <<TOML
[[clusters]]
name = "$1"
endpoints = [{ address = "$2" }]
[[routes]]
name = "$1"
match = { hosts = ["127.0.0.1"], prefix = "/$1${5:-}" }
rewrite = { prefix = "${5:-/}" }
cluster = "$1"
timeout = "30s"
stream_timeout = "1h"
plugins.auth = $3
$policy
$4
TOML
}
quay_config() { # with "policy" or nothing
  policy=""
  cat <<TOML
log = { level = "warn", format = "text" }
access_log = { disabled = true }
admin = { address = "127.0.0.1:19902" }
auth.identity = { secret = "$identity" }
[[listeners]]
name = "public"
address = "127.0.0.1:18000"
[[listeners]]
name = "pier-tcp"
address = "127.0.0.1:17000"
tcp = { cluster = "pier-tcp" }
[[clusters]]
name = "pier-tcp"
endpoints = [{ address = "127.0.0.1:17002" }]
[[auth.providers]]
name = "users"
ward = { issuer = "$issuer", apps = ["$app"], jwks_url = "$jwks", jwks = { allow_http = true } }
TOML
  if [ "$1" = policy ]; then
    policy='plugins.client_policy = "apps"'
    cat <<TOML
[[client_policies]]
name = "apps"
upgrade_url = "https://example.com/get"
platforms = { e2e = { minimum = "2.0.0", recommended = "3.0.0" } }
TOML
  fi
  # What a page may send and read. ward, and mast at its edge, answer pages
  # themselves; a second answer of quay's would break theirs.
  cors='plugins.cors = { allowed_origins = ["*"], allowed_methods = ["GET", "POST", "PUT", "DELETE"], allowed_headers = ["Authorization", "Content-Type", "X-Client-Platform", "X-Client-Version"], exposed_headers = ["Retry-After", "X-Client-Update-Available", "X-Client-Upgrade-Url"] }'
  # The services refuse writes that a browser says come from another origin.
  # quay answered for the origin, and a page's token is no cookie that others
  # could have it send, so they need not hear of it.
  api="$cors
request_headers = { remove = [\"Origin\", \"Sec-Fetch-Site\"] }"
  route ward 127.0.0.1:18080 '{ public = true }' ''
  route lark 127.0.0.1:18081 '{ providers = ["users"] }' "$api"
  route till 127.0.0.1:18082 '{ providers = ["users"] }' "$api"
  route bell 127.0.0.1:18083 '{ providers = ["users"] }' "$api"
  route mast 127.0.0.1:18084 '{ public = true }' ''
  route pier 127.0.0.1:17001 '{ public = true }' "$cors"
  # Only what is for users: these serve the backends' API under the same host.
  if [ -n "$crate" ]; then route crate 127.0.0.1:18085 '{ providers = ["users"] }' "$api" /v1/files; fi
  if [ -n "$murmur" ]; then route murmur 127.0.0.1:18086 '{ providers = ["users"] }' "$api" /v1/feed; fi
  cat <<TOML
[[routes]]
name = "ward-host"
match = { hosts = ["localhost"] }
cluster = "ward"
timeout = "30s"
plugins.auth.public = true
$policy
# A route that lets one request through, to meet a rate limit.
[[routes]]
name = "limited"
match = { hosts = ["127.0.0.1"], prefix = "/limited" }
rewrite = { prefix = "/" }
cluster = "bell"
plugins.auth.providers = ["users"]
plugins.rate_limit.per_subject = { rate = 1, per = "1h", burst = 1 }
# And one whose service is not there.
[[clusters]]
name = "down"
endpoints = [{ address = "127.0.0.1:9" }]
[[routes]]
name = "down"
match = { hosts = ["127.0.0.1"], prefix = "/down" }
cluster = "down"
plugins.auth.providers = ["users"]
TOML
}
quay_config policy > "$state/quay.toml"
versions=1
if ! "$state/quay" check -config "$state/quay.toml" >"$state/quay-check.log" 2>&1; then
  if ! grep -q client_polic "$state/quay-check.log"; then cat "$state/quay-check.log"; exit 1; fi
  echo "this quay has no client policies: the tests of client versions are skipped"
  versions=""
  quay_config plain > "$state/quay.toml"
fi

start quay "$state/quay" -config "$state/quay.toml"
wait_up http://127.0.0.1:19902/readyz quay
start stripe "$state/stripe-fake" -addr 127.0.0.1:17111 -public-url http://127.0.0.1:17111 \
  -webhook-url http://127.0.0.1:18082/stripe/webhook -webhook-secret whsec_local
wait_up http://127.0.0.1:17111/healthz stripe
for s in till bell; do
  "$state/$s" import "$state/$s-apps.toml" -config "$state/$s.toml" -yes >"$state/$s-import.log" 2>&1 ||
    { cat "$state/$s-import.log"; exit 1; }
done
services="lark:19101 till:19102 bell:19103 mast:19104 pier:19901${crate:+ crate:19105}${murmur:+ murmur:19106}"
for s in $services; do
  start "${s%:*}" "$state/${s%:*}" -config "$state/${s%:*}.toml"
done
for s in $services; do
  wait_up "http://127.0.0.1:${s#*:}/readyz" "${s%:*}"
done

# Flags: one switch for the platform of the tests, one text for everybody.
flags='{"flags":{
  "new-editor":{"type":"bool","default":"off","rules":[{"id":"e2e","platforms":["e2e"],"serve":"on"}]},
  "theme":{"type":"string","variants":{"a":"light","b":"dark"},"default":"b"}}}'
curl -fsS -H "Authorization: Bearer $operator" -H 'Content-Type: application/json' \
  -d "$(jq -n --arg d "$flags" '{documentJson: $d, comment: "e2e"}')" \
  "http://127.0.0.1:18084/v1/apps/$app/envs/prod/releases" >/dev/null

export SAIL_E2E_ADMIN=$admin_token SAIL_E2E_GATEWAY=http://127.0.0.1:18000 SAIL_E2E_WARD=$issuer SAIL_E2E_APP=$app \
  SAIL_E2E_PIER_TCP=tcp://127.0.0.1:17000 SAIL_E2E_VERSIONS=$versions \
  SAIL_E2E_BACKEND_WARD=$ward SAIL_E2E_SECRET_KEY=$sk \
  SAIL_E2E_BACKEND_BELL=http://127.0.0.1:18083 SAIL_E2E_BELL_KEY=$bell_key \
  SAIL_E2E_BACKEND_MAST=http://127.0.0.1:18084 SAIL_E2E_MAST_KEY=$operator \
  SAIL_E2E_STRIPE=http://127.0.0.1:17111 SAIL_E2E_APPSTORE=${appstore:+http://127.0.0.1:17113} \
  SAIL_E2E_CRATE=$crate SAIL_E2E_MURMUR=$murmur
cd "$root/packages/sail"
dart test -t e2e --run-skipped -r expanded test/e2e_test.dart test/e2e_gateway_test.dart "$@"
if [ -n "${E2E_WEB:-}" ]; then
  dart test -t e2e --run-skipped -r expanded -p chrome test/e2e_web_test.dart
fi
