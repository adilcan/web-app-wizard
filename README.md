# Web App Wizard

Turns a website or a browser game into a real GNOME app: its own launcher, its own icon in the dock,
its own window without browser bars, and its own Chrome profile.

![Web App Wizard and an app it made](docs/wizard.png)

## What it does

- Give it a name and a URL, press **Add app**. The app shows up in your app grid and can be pinned.
- Icon: your own image, or the site's biggest icon if you leave it empty.
- Every app gets its own Chrome data folder. Logins, cookies and saves are not shared with your main
  Chrome or with the other apps, and the cache stays on disk, so big games are not downloaded again.
- Opens full screen if you want (F11 leaves it).
- Can install [uBlock Origin Lite](https://chromewebstore.google.com/detail/ddkjiahejlhfcafbddmgiahcphecmpfh)
  per app. You click “Add to Chrome” once; the window closes by itself.
- Edit later: a rename keeps logins, saves and dock pins. Delete removes the app with all its data.

## Install

Needs Google Chrome, Python 3 with PyGObject, GTK 4, libadwaita and Pillow. No root for the installer itself.

```sh
sudo apt install python3-gi gir1.2-adw-1 python3-pil    # Ubuntu / Debian
git clone https://github.com/adilcan/web-app-wizard.git
cd web-app-wizard
./install.sh                # ./install.sh --uninstall removes the wizard, not your apps
```

Then open **Web App Wizard** from your apps. Tested on Ubuntu 26.04, GNOME 50 (Wayland), Chrome 159.

## From a terminal

```sh
web-app add "Star Hopper" https://star-hopper.example icon.png   # --windowed: not full screen
web-app edit star-hopper --name "Star Hopper 2" --windowed
web-app list
web-app adblock star-hopper
web-app rm star-hopper      # also deletes its logins, saves and cache
```

`web-app setup --personal` also adds “Chrome (Personal)”, a second everyday Chrome that is fully separate
from your main one.

The tool goes to `~/.local/bin`. If `web-app` is not found, add that folder to your `PATH`.

## Where things are

| Path | What |
| --- | --- |
| `~/.local/share/applications/webapp-<name>.desktop` | the launcher |
| `~/.local/share/icons/web-app/` | icons |
| `~/.config/chrome-personal-apps/<name>` | the app's Chrome data: logins, saves |
| `~/.cache/chrome-personal-apps/<name>` | its cache |

## Notes for the curious

- One data folder per app is not only for privacy: Chrome reads `--start-fullscreen` only when its process
  starts, so an app opened into an already running Chrome would not go full screen.
- On Wayland, Chrome names an app window `chrome-<host>_<path>-Default`, with `/` turned into `_`
  (`https://example.com/` → `chrome-example.com__-Default`) and ignores `--class` for it. The launcher's
  `StartupWMClass` has to match exactly, otherwise the dock shows the page's favicon as a second icon.
- Apps start with `--disable-dawn-features=tiered_adapter_limits`, so WebGPU games see the GPU's real limits.
  Without it, some of them draw a black scene on integrated GPUs.

The apps in the screenshot are made up.

## License

[MIT](LICENSE). Not affiliated with Google or GNOME.
