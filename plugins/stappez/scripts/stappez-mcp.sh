#!/bin/sh
# Starts the MCP helper that ships inside Stappez.app (Contents/MacOS/stappez-agent).
# The helper must run from its physical path: Stappez derives the connection
# rendezvous from it. STAPPEZ_APP may name a Stappez.app installed elsewhere.
set -eu

helper_of() {
  [ -d "$1" ] || return 1
  dir=$(cd -P "$1/Contents/MacOS" 2>/dev/null && pwd -P) || return 1
  [ -x "$dir/stappez-agent" ] || return 1
  printf '%s\n' "$dir/stappez-agent"
}

found=""
if [ -n "${STAPPEZ_APP:-}" ]; then
  found=$(helper_of "$STAPPEZ_APP") || {
    echo "stappez: STAPPEZ_APP ($STAPPEZ_APP) is not a Stappez app with the MCP helper." >&2
    exit 1
  }
else
  for app in /Applications/Stappez.app "$HOME/Applications/Stappez.app"; do
    if found=$(helper_of "$app"); then break; fi
    found=""
  done
  if [ -z "$found" ] && command -v mdfind >/dev/null 2>&1; then
    found=$(mdfind 'kMDItemFSName == "Stappez.app"' 2>/dev/null | while IFS= read -r app; do
      if helper=$(helper_of "$app"); then printf '%s\n' "$helper"; break; fi
    done)
  fi
fi

if [ -z "$found" ]; then
  echo "stappez: Stappez.app was not found. Install Stappez from https://stappez.com, or set STAPPEZ_APP to its path." >&2
  exit 1
fi

app=${found%/Contents/MacOS/stappez-agent}
if ! codesign --verify --strict "$app" 2>/dev/null; then
  echo "stappez: $app has an invalid code signature; reinstall Stappez." >&2
  exit 1
fi

exec "$found" --stdio
