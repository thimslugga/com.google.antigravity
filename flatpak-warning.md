# Flatpak Warning

**Warning:** You are running an unofficial Flatpak version of Antigravity!

This version is running inside a container and is therefore not able to access SDKs on your host system!

Please open issues under: https://github.com/flathub/com.google.antigravity/issues

To execute commands on the host system, run inside the sandbox:

```shell
$ host-spawn <COMMAND>
```

To make the Integrated Terminal automatically use the host system's shell, you can add this to your profile settings:

```json
{
    "terminal.integrated.defaultProfile.linux": "bash",
    "terminal.integrated.profiles.linux": {
        "bash": {
            "path": "host-spawn",
            "args": ["bash"]
        }
    }
}
```

This Flatpak provides a standard development environment (gcc, python, etc).

To see what's available:

```shell
$ flatpak run --command=sh com.google.antigravity
$ ls /usr/bin (shared runtime)
$ ls /app/bin (bundled with this flatpak)
```

To get support for additional languages or tools within the Flatpak, you have to install SDK extensions:

```shell
$ flatpak install flathub org.freedesktop.Sdk.Extension.golang
$ FLATPAK_ENABLE_SDK_EXT=golang flatpak run com.google.antigravity
```
