#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/vault" <<'STUB'
#!/bin/bash
[[ "$*" == 'kv get -format=json -mount=secret workspaces/avalanche/shared/build' ]] || exit 3
echo called >> "$TMPDIR/calls"
echo diagnostic-canary >&2
case "$MODE" in
    ok) echo '{"data":{"data":{"token":"fake $ * = value","extra":"ignored"}}}' ;;
    missing) echo '{"data":{"data":{"extra":"ignored"}}}' ;;
    invalid) echo '{"data":{"data":{"token":"bad\u0000value"}}}' ;;
    failure) echo '{"data":{"data":{"token":"partial"}}}'; exit 1 ;;
esac
STUB
chmod +x "$tmp/vault"
run() {
    env -i PATH="$tmp:/usr/bin:/bin" TMPDIR="$tmp" MODE="$1" VAULT_TOKEN=fake \
        ./container/bin/vault-exec "$2" -- /bin/bash -c '
            [[ $AVALANCHE_BUILD_TOKEN == "fake \$ * = value" && ! -v VAULT_TOKEN && ! -v extra ]] || exit 8
            [[ $1 == "two words" ]] || exit 9
            exit 37
        ' child 'two words' > "$tmp/out" 2>&1
}
run ok unauthorized && exit 1 || [[ $? == 64 ]]
[[ ! -e "$tmp/calls" ]]
run ok avalanche-build && exit 1 || [[ $? == 37 ]]
[[ ! -s "$tmp/out" ]]
for mode in failure invalid missing; do
    run "$mode" avalanche-build && exit 1 || [[ $? == 1 ]]
    [[ $(cat "$tmp/out") == 'vault-exec: cannot load profile' ]]
done
[[ $(wc -l < "$tmp/calls") == 4 ]]
echo 'vault-exec tests passed'
