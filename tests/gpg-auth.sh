#!/usr/bin/env bash
# cspell:ignore gpgconf signingkey
set -euo pipefail

root="$(cd -- "$(dirname -- "$0")/.." && pwd -P)"
tmp="$(mktemp -d "${TMPDIR:-/tmp}/mom-gpg-auth-test.XXXXXXXX")"
trap 'rm -rf -- "$tmp"' EXIT

export HOME="$tmp/home"
export GIT_CONFIG_GLOBAL=/dev/null
export GIT_CONFIG_SYSTEM=/dev/null
export GPG_TEST_LOG="$tmp/gpg.log"
mkdir -p "$HOME" "$tmp/bin" "$tmp/repo/.mom.cache/example/content"
export PATH="$tmp/bin:$PATH"
unset GPG_KEY_ID GPG_PRIVATE_KEY GPG_PASSPHRASE

cat >"$tmp/bin/gpg" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$*" >>"$GPG_TEST_LOG"
case " $* " in
  *" --import "*|*" --detach-sign "*) cat >/dev/null ;;
esac
EOF
cat >"$tmp/bin/gpgconf" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
if [[ "$1" == "--change-options" ]]; then cat >/dev/null; fi
EOF
chmod +x "$tmp/bin/gpg" "$tmp/bin/gpgconf"

git -C "$tmp/repo" init -q
script="$tmp/repo/.mom.cache/example/content/gpg-container.sh"
cp "$root/inventory/gpg-auth/gpg-container.sh" "$script"
chmod +x "$script"
cd "$(dirname -- "$script")"

./gpg-container.sh
if git config --local --get gpg.program >/dev/null; then
  echo "Signing changed without GPG credentials" >&2
  exit 1
fi

export GPG_KEY_ID=test-key GPG_PRIVATE_KEY=test-key-data GPG_PASSPHRASE=test-passphrase
./gpg-container.sh
test "$(git config --local --get user.signingkey)" = test-key
test "$(git config --local --get commit.gpgsign)" = true
test "$(git config --local --get gpg.program)" = "$script"
"$script" --version
grep -Fq -- "--homedir $HOME/.gnupg-container --version" "$GPG_TEST_LOG"
echo "GPG inventory test passed"
