#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
HELPERS_DIR="$REPO_DIR/debian/docker/bin"

for i in 1 2 3; do
    runner="vegito-local-github-actions-github-actions-runner-$i"

    echo "🔧 Updating $runner"

    docker cp "$HELPERS_DIR/." \
        "$runner:/usr/local/bin/"

    for script in "$HELPERS_DIR"/*; do
        name="$(basename "$script")"

        docker exec -u 0 "$runner" \
            chmod 0755 "/usr/local/bin/$name"

        docker exec "$runner" \
            bash -n "/usr/local/bin/$name"

        local_sha="$(sha256sum "$script" | cut -d ' ' -f1)"

        remote_sha="$(
            docker exec "$runner" \
                sha256sum "/usr/local/bin/$name" |
                cut -d ' ' -f1
        )"

        if [[ "$local_sha" != "$remote_sha" ]]; then
            echo "❌ Checksum mismatch: $name" >&2
            exit 1
        fi
    done

    echo "✅ $runner updated successfully"
done
