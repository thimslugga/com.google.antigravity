# Google Antigravity Flatpak

This repository contains the Flatpak manifest and auxiliary files to build and package [Antigravity](https://antigravity.google/), Google's AI-native code editor.

**Notes**

- This is a wrapper around the proprietary Linux binary.
- It runs in a sandbox.
- To access host tools e.g. git, docker, etc., use `host-spawn` or the integrated terminal configuration that is mentioned in `flatpak-warning.md`.
- Configuration files are stored in `~/.var/app/com.google.antigravity/`.

## Usage

```bash
flatpak run com.google.antigravity
```

```bash
flatpak run --command=sh com.google.antigravity
```

### Run flatpak Antigravity from host terminal

If you want to run antigravity /path/to/file from the host terminal just add this to your shells rc file:

```bash
alias antigravity="flatpak run com.google.antigravity"
```

### Terminal Editor

`flatpak-spawn --host` is used to access host tools.

```json
{
  "terminal": {
    "shell": {
      "with_arguments": {
        "program": "/usr/bin/flatpak-spawn",
        "args": ["--host", "--env=TERM=xterm-256color", "sh", "-c", "exec $(getent passwd $USER | cut -d: -f7)"]
      }
    }
  }
}
```

`host-spawn` can also be used to access host tools.

```json
{
  "terminal": {
    "shell": {
      "with_arguments": {
        "program": "/app/bin/host-spawn",
        "args": ["sh", "-c", "exec $(getent passwd $USER | cut -d: -f7)"]
      }
    }
  }
}
```

## Build

You need `flatpak` and `flatpak-builder` installed.

You also need the Electron BaseApp runtime:

```bash
flatpak install --user flathub org.electronjs.Electron2.BaseApp//25.08
```

To build and install the Flatpak locally:

```bash
flatpak run org.flatpak.Builder --user --install --force-clean build-dir com.google.antigravity.yml
```

## License
