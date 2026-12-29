#!/usr/bin/env bash
# Runs the Field Note 08 test. Everything stays under $LAB and on 127.0.0.1.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
: "${LAB:?set LAB to an empty directory}" "${CODER_BIN:?path to an AGPL coder binary}" "${UBUNTU_IMG:?path to an Ubuntu 24.04 amd64 cloud image}"
for t in terraform qemu-system-x86_64 qemu-img genisoimage nc initdb pg_ctl createdb node python3 curl; do command -v $t >/dev/null || { echo "missing: $t"; exit 1; }; done
mkdir -p "$LAB"; LAB=$(cd "$LAB" && pwd); [ -z "$(ls -A "$LAB")" ] || { echo "LAB is not empty"; exit 1; }
umask 077; cd "$LAB"; mkdir home run forks
cp "$CODER_BIN" coder; ln -s "$(realpath "$UBUNTU_IMG")" ubuntu.img
export A=http://127.0.0.1:37080/api/v2; PW="T9!$(head -c 18 /dev/urandom | base64 | tr -d '/+=')"
cleanup() { if [ -f "$LAB/server.pid" ]; then P=$(cat "$LAB/server.pid"); kill "$P" 2>/dev/null || true; for _ in $(seq 20); do kill -0 "$P" 2>/dev/null || break; sleep 1; done; kill -9 "$P" 2>/dev/null || true; fi; for p in "$LAB"/vms/*/qemu.pid; do [ -f "$p" ] && kill "$(cat "$p")" 2>/dev/null || true; done; pg_ctl -D "$LAB/pg" -m fast stop >/dev/null 2>&1 || true; }
trap cleanup EXIT

initdb -D pg -U coder -A trust >/dev/null
pg_ctl -D pg -o "-p 55432 -c listen_addresses=127.0.0.1 -k $LAB/run" -l pg.log -w start >/dev/null
createdb -h 127.0.0.1 -p 55432 -U coder coder
env -i HOME="$LAB/home" PATH="$PATH" CODER_HTTP_ADDRESS=127.0.0.1:37080 CODER_ACCESS_URL=http://10.0.2.100:37080 \
  CODER_PG_CONNECTION_URL='postgres://coder@127.0.0.1:55432/coder?sslmode=disable' CODER_TELEMETRY_ENABLE=false CODER_UPDATE_CHECK=false \
  CODER_DERP_SERVER_STUN_ADDRESSES=disable CODER_CACHE_DIRECTORY="$LAB/home/cache" "$LAB/coder" server >server.log 2>&1 &
echo $! > server.pid
for _ in $(seq 60); do curl -sf http://127.0.0.1:37080/healthz >/dev/null && break; sleep 1; done

j() { python3 -c "import json,sys; d=json.load(sys.stdin); print(d$1)"; }
api() { curl -s -H "Coder-Session-Token: $(cat "$1.tok")" "${@:3}" "$A/$2"; }
login() { curl -s -XPOST $A/users/login -d "{\"email\":\"$1@test.invalid\",\"password\":\"$PW\"}" | j "['session_token']" > "$1.tok"; }
c() { env HOME="$LAB/home" CODER_URL=http://127.0.0.1:37080 CODER_SESSION_TOKEN="$(cat "$1.tok")" "$LAB/coder" "${@:2}"; }
curl -s -XPOST $A/users/first -d "{\"email\":\"admin@test.invalid\",\"username\":\"admin\",\"password\":\"$PW\",\"trial\":false}" >/dev/null
login admin; ORG=$(api admin users/me | j "['organization_ids'][0]")
for u in alice bob; do api admin users -XPOST -d "{\"email\":\"$u@test.invalid\",\"username\":\"$u\",\"password\":\"$PW\",\"login_type\":\"password\",\"organization_ids\":[\"$ORG\"]}" >/dev/null; login $u; done

ws() { api "${2:-alice}" "users/alice/workspace/$1"; }
agent() { ws "$1" "${2:-alice}" | python3 -c "import json,sys; d=json.load(sys.stdin); print(next((a['id'] for r in d['latest_build']['resources'] or [] for a in r.get('agents') or []),''))"; }
results() { local a; for _ in $(seq 60); do a=$(agent "$1"); [ -n "$a" ] && api alice "workspaceagents/$a/logs" > "$1.json" && grep -q 'RESULT done' "$1.json" && break; sleep 4; done
  python3 -c "import json,sys; [print('  ',l['output'].split('RESULT ',1)[1]) for l in json.load(open(sys.argv[1])) if 'RESULT ' in l['output']]" "$1.json"; }
keycode() { curl -s -o /dev/null -w '%{http_code}' -H "Coder-Session-Token: $1" $A/workspaceagents/me/gitsshkey; }

for s in all no_user_data; do n=ws-${s//_/-}
  c admin templates push "$n" -d "$HERE/template" --variable "lab=$LAB" --variable "scope=$s" --yes >"push-$s.log" 2>&1 || { tail -5 "push-$s.log"; exit 1; }
  c alice create "$n" --template "$n" --yes --no-wait >/dev/null 2>&1; echo "== guest results, token scope $s"; results "$n"; done

W=ws-all; ID=$(ws $W | j "['id']"); OLD=$(grep -o 'CODER_AGENT_TOKEN=[0-9a-f-]*' "vms/$ID/user-data" | cut -d= -f2)
echo "== shared reviewer"
B64=$(printf '%s\n' 'curl -s -o /tmp/k -w "KEYHTTP=%{http_code}\n" -H "Coder-Session-Token: $CODER_AGENT_TOKEN" http://10.0.2.100:37080/api/v2/workspaceagents/me/gitsshkey; rm -f /tmp/k' 'cd /tmp && rm -rf r && git init -q r && cd r && echo x > x && git add x && git commit -qm x; echo ROOT=$(sudo id -u) COMMIT_AUTHOR=$(git log -1 --format=%an); sleep 1' | base64 -w0)
for n in ws-all ws-no-user-data; do c alice sharing add $n --user bob:use >/dev/null 2>&1; echo "  bob in alice/$n:"
  node "$HERE/pty.mjs" "$(cat bob.tok)" "$(agent $n bob)" "bash -c 'echo $B64|base64 -d|bash'" | grep -aoE '(KEYHTTP|ROOT)=.*' | sed 's/^/   /'; c alice sharing remove $n --user bob >/dev/null 2>&1; done

echo "== token lifetime and initiator"
echo "   token while running: $(keycode "$OLD")"; c admin stop alice/$W --yes >/dev/null 2>&1; echo "   token after stop: $(keycode "$OLD")"
fork() { local d=forks/$1; mkdir -p "$d"; qemu-img create -q -f qcow2 -b "$LAB/vms/$ID/disk.qcow2" -F qcow2 "$d/disk.qcow2"
  sed "s/@TOKEN@/$OLD/" "$HERE/fork-user-data" > "$d/user-data"; printf 'instance-id: fork-%s\nlocal-hostname: fork\n' "$1" > "$d/meta-data"
  genisoimage -quiet -o "$d/seed.iso" -V cidata -J -r "$d/user-data" "$d/meta-data"
  timeout 240 qemu-system-x86_64 -enable-kvm -cpu host -m 2048 -smp 2 -display none -serial "file:$d/console.log" -drive "file=$d/disk.qcow2,if=virtio" -drive "file=$d/seed.iso,media=cdrom,readonly=on" -nic "$2" </dev/null >/dev/null 2>&1 || true
  echo "== fork: $1"; grep -a FORK "$d/console.log" | sed 's/^/   /'; }
fork no-network none; fork open-network-control user,model=virtio-net-pci
c admin start alice/$W --yes >/dev/null 2>&1; ws $W | python3 -c "import json,sys; d=json.load(sys.stdin); print('== restarted by',d['latest_build']['initiator_name'],'| owner',d['owner_name'])"; results $W | grep -E 'git_author|gitsshkey_http'
for n in ws-all ws-no-user-data; do c alice stop $n --yes >/dev/null 2>&1; done
