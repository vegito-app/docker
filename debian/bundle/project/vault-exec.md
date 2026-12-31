# One-shot Vault injection

The project Bake context already copies container/bin into /usr/local/bin.
Requires Bash, jq and Vault CLI. Run `bash test-vault-exec.sh` with dummy data.
No entrypoint, login or shell initialization changes.

Example after separate ACL approval and provisioning:
`vault-exec avalanche-build -- ./trusted-build`. This proposed profile
reads KV v2 secret/workspaces/avalanche/shared/build once, selects the
nonempty single-line string token and exports only AVALANCHE_BUILD_TOKEN
from that response. The command replaces the wrapper, preserving signals
and status. No cache, renewal, temporary secret file or automatic login.
Add mappings only through review. Never map arbitrary environment names,
GitHub signing keys or delegation credentials.

Prefer Vault Agent process supervisor and env_template for long-lived
services needing automatic auth, renewal and restart on change. For an
interactive one-shot command use the existing authenticated CLI session.
Trust the workstation, PATH, CLI configuration and child. This is not a
sandbox. Same-user processes, descendants, crash dumps and child logs can
expose environment values. Removing Vault variables does not hide a token
helper or home directory. Use a separate OS identity for isolation.
KV authorization covers the whole record, so isolate fields by audience.

## Shell transition

1. Inventory variable names only. Keep an independent recovery session and
   verify a second SSH login, SSH_AUTH_SOCK and emergency access before edits.
2. Provision one low-risk record separately. Test the wrapper in a clean
   subshell with synthetic data, then pilot a trusted command. Never use
   printenv, tracing, command substitution or shell interpolation for secrets.
3. Switch one caller at a time. Remove its old export only after fresh
   login and failure tests. Leave SSH agent setup, OIDC and recovery intact.
   Rotate formerly persistent values after cutover. Roll back the caller
   via the approved recovery session without copying values into dotfiles.
