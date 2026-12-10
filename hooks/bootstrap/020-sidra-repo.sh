#!/usr/bin/env sh
# shellcheck disable=SC3043

# shellcheck source=/dev/null
. "$ANVIL_HOOK_SUPPORT"

bootstrap_hook_sidra_repo() {
  case "$ANVIL_OS" in
    # See: https://pkg.wimpys.world/#sidra
    arch | cachyos)
      if ! grep -q '^\[wimpysworld\]$' /etc/pacman.conf; then
        need_cmd pacman-key

        local gpg_key
        gpg_key="$(mktemp_file)"
        cleanup_file "$gpg_key"

        download https://pkg.wimpys.world/keys/wimpysworld.asc "$gpg_key"

        info "Importing wimpysworld GPG key"
        indent as_root pacman-key --add - <"$gpg_key"
        indent as_root pacman-key --lsign-key B39939A127C7A8D338F53A3AE132098A87DB88E0

        info "Adding wimpysworld repository"
        as_root tee -a /etc/pacman.conf <<-'EOF' >/dev/null
	
		# Sidra Repository
		[wimpysworld]
		SigLevel = Required
		Server = https://pkg.wimpys.world/$arch
		EOF
      fi
      ;;
  esac
}
