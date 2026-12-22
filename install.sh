#!/bin/sh
# Install Web App Wizard for the current user (no root needed).
#   ./install.sh               install or update
#   ./install.sh --uninstall   remove the wizard; the apps you added keep working
set -eu
here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin/web-app"
entry="$HOME/.local/share/applications/lotus.WebAppWizard.desktop"

if [ "${1:-}" = "--uninstall" ]; then
    rm -f "$bin" "$entry"
    echo "Removed. Your web apps are still there (delete them in the wizard before uninstalling)."
    exit 0
fi

python3 - <<'PY' || { echo "Missing packages. On Ubuntu/Debian: sudo apt install python3-gi gir1.2-adw-1 python3-pil" >&2; exit 1; }
import gi
gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, Gtk
import PIL
PY
command -v google-chrome-stable >/dev/null || command -v google-chrome >/dev/null ||
    echo "Note: Google Chrome was not found. The apps need it: https://www.google.com/chrome/"

mkdir -p "$(dirname "$bin")"
install -m 755 "$here/web-app" "$bin"
"$bin" setup
echo "Installed. Open “Web App Wizard” from your apps, or run: web-app"
