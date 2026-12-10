#!/usr/bin/env sh
# shellcheck disable=SC3043

# shellcheck source=/dev/null
. "$ANVIL_HOOK_SUPPORT"

bootstrap_hook_aerospace_homebrew_tap() {
  case "$ANVIL_OS" in
    macos)
      if ! brew tap-info --installed --json \
        | jq -e 'any(.[]; .name == "nikitabobko/tap")' >/dev/null; then
        need_cmd brew

        info "Adding Homebrew tap for AeroSpace"
        indent brew tap nikitabobko/tap
        indent brew trust --cask nikitabobko/tap/aerospace
      fi
      ;;
  esac
}
