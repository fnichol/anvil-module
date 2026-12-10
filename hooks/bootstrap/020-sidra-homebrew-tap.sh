#!/usr/bin/env sh
# shellcheck disable=SC3043

# shellcheck source=/dev/null
. "$ANVIL_HOOK_SUPPORT"

bootstrap_hook_sidra_homebrew_tap() {
  case "$ANVIL_OS" in
    # See: https://brew.wimpys.world/#sidra
    macos)
      if ! brew tap-info --installed --json \
        | jq -e 'any(.[]; .name == "wimpysworld/tap")' >/dev/null; then
        need_cmd brew

        info "Adding Homebrew tap for Sidra"
        indent brew tap wimpysworld/tap https://brew.wimpys.world/tap.git
        indent brew trust --cask wimpysworld/tap/sidra
      fi
      ;;
  esac
}
