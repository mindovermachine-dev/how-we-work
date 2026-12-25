<!-- cspell:ignore mindovermachine -->

# GPG authentication inventory

Import `@@mindovermachine-dev/how-we-work gpg-auth` into a MOM project's
`mom.inventory.yml`, fetch its imports, then run `gh mom task gpg-auth`.
This requires a gh-mom version that supports `inventory/gpg-auth/inventory.yml`.

The task uses `GPG_KEY_ID` and `GPG_PRIVATE_KEY`, with an optional
`GPG_PASSPHRASE`, to configure signing in the consuming Git repository.
When neither required variable is set, it leaves signing unchanged.

Git uses the cached script as its GPG program. Clearing the MOM cache removes
that program and breaks signing until the import is fetched and the task is
run again.

Run `bash tests/gpg-auth.sh` from the repository root to test the helper using
an isolated Git repository and fake GPG commands.
