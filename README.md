# Asus-Merlin-Orbit-Dashboard

A dashboard tab for the **Asuswrt-Merlin** web interface: your network as a live 3D map, plus the settings you actually change, on one page. English and Turkish, light and dark.

![Overview with the 3D network map](docs/overview.png)

> **No guarantee.** This has been tested on one router only, the RT-BE92U. It may not work, or may work only partly, on yours. It runs as root on your router and you install it at your own risk.

## Features

- **3D network map** (three.js): the router in the middle, one orbit per band, devices pushed outwards by weak signal, and particles that follow each Wi-Fi device's live download and upload speed. A flat 2D map is one click away.
- **Devices**: names, fixed IP addresses, blocking, a timed pause (30 minutes to 12 hours), schedules, Wake-on-LAN, new-device alerts, data used per Wi-Fi device.
- **Wi-Fi**: channels, QR codes and switching your guest networks on and off. **Internet**: DNS with optional DNS over TLS, UPnP, port forwarding, speed test.
- **Router status**: CPU and Wi-Fi temperatures, new-firmware notice, OpenVPN and WireGuard tunnels.
- **History**: traffic, ping, CPU, memory and a log of internet outages.
- **Updates** from the page, and a **problem report** for bug reports that leaves out network names, addresses and device names.
- **Phone notifications** through [ntfy](https://ntfy.sh): new device, internet back, new firmware and more.

## Requirements

- Asuswrt-Merlin with add-on pages (`am_addons`, 384.15 or newer)
- *Administration > System > Enable JFFS custom scripts and configs*
- About 1 MB on `/jffs`
- A USB drive is optional. Without it, history and data usage do not survive a reboot.

## Install or update

```sh
curl -fsSL https://raw.githubusercontent.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/main/install.sh | sh
```

Then log in to the router and open the **Dashboard** tab. Settings are kept when you update.

## Install with an AI assistant

An AI coding agent that can run commands on your computer (Claude Code, Codex CLI, Cursor and similar) can install this for you and fix what breaks on your model.

First, on the router:

1. *Administration > System*: turn on **Enable JFFS custom scripts and configs**.
2. Same page: set **Enable SSH** to **LAN only**. Add your computer's public key under **Authorized Keys**, so the assistant never needs your router password.
3. Reboot the router.

Then give the assistant this prompt, with your own user name and router address:

```text
Install https://github.com/Jarvis322/Asus-Merlin-Orbit-Dashboard on my Asuswrt-Merlin
router. Connect with: ssh USER@ROUTER_IP

1. Read the README, install.sh and the scripts before running anything.
2. Tell me my model and firmware version, and whether the requirements are met.
3. Save a copy of /jffs/scripts to my computer first.
4. Ask me before you run the installer, and before any other change on the router.
5. Run the installer, then check that the Dashboard tab is mounted, that
   /www/user/rtdash-data.htm holds valid JSON and that my Wi-Fi bands and devices
   in it are correct. Search the system log for "rt-dashboard".
6. If something is wrong on my model, find the cause, show me the change and ask
   before applying it.

Never change my router password, Wi-Fi settings or internet settings, never turn
off hardware acceleration, and do not reboot without asking. Never publish my
network names, device names, MAC or IP addresses, or any password or token.
```

Check what the assistant proposes before you agree: it is working on your router's root account.

If you had to change something to make it work, please send a pull request or open an issue with your model and firmware.

## Uninstall

```sh
/jffs/addons/rt-dashboard/rt-dashboard.sh uninstall
```

Names, IP reservations, port forwards and Wi-Fi channels you set stay in the router settings. Blocking and schedules stop.

## Compatibility

Developed and tested on one router: **RT-BE92U, Asuswrt-Merlin 3006.102.9**. The code reads radio names, bands and features from the router instead of assuming a model, but other models are untested. Please open an issue with your model and firmware, whether it works or not.

Known limits:

- Wired devices have no per-device speed or data usage: hardware acceleration bypasses the counters, and the dashboard does not turn it off.
- On older ARM models the Wi-Fi temperature formula is a best guess.
- Traffic history on non-PPPoE connections has not been verified.

## Zapret guard

When Zapret is installed and enabled, the router:

- checks every minute that the process and its firewall rules are there, and puts them back;
- opens your test sites (`discord.com` by default) every five minutes. If none opens while the internet works, it restarts Zapret once and then sends a phone notification;
- lets you try another strategy from the page, and restores the old one if the test sites do not open.

Use a test site that your provider really blocks, otherwise the test cannot notice that the bypass stopped working.

## Guest networks

Create the network in the router's own settings first; the dashboard only switches existing ones. Switching restarts Wi-Fi, so wireless devices drop for a moment. This has not been tried on real hardware yet.

## Reporting a problem

Open *Settings > Problem report*, press **Create report** and paste it into a [new issue](https://github.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/issues/new).

## Optional integrations

Cards appear only when the router has the matching software:

| Card | Needs |
|---|---|
| Zapret | [zapret](https://github.com/bol-van/zapret) in `/opt/zapret` (see [Asus-Merlin-Zapret-GUI](https://github.com/Jarvis322/Asus-Merlin-Zapret-GUI)) |
| Upload speed limit (CAKE) | your own `/jffs/scripts/bufferbloat-control.sh` with `enable <rate>` and `disable`. Traffic handled by hardware acceleration skips CAKE, so the limit may have little effect |
| Full backup | [BACKUPMON](https://github.com/ViktorJp/BACKUPMON) |
| Zapret backup | your own `/jffs/scripts/zapret-backup.sh` |

## Privacy and security

- The page sits behind the router login. Changes are sent as router service events and every argument is validated on the router.
- No telemetry, and the page loads no code from the internet. The router pings `8.8.8.8` to measure latency, and `1.1.1.1` when that fails.
- Once a day the router asks GitHub for the latest version number; you can turn this off under *Settings*. Nothing is installed until you press **Update**, which downloads this repository over HTTPS and runs it as root.
- The speed test, when you start it, runs in your browser against `speed.cloudflare.com`.
- Phone notifications are off until you enter an ntfy address. Messages name the device, so use a long random topic and keep it secret.

## Development

The page is `dashboard.asp`, the router side is `rt-dashboard.sh`, `rt-settings.sh`, `rt-extras.sh` and `rt-zapret.sh`. Raise the number in `VERSION` when you release a change, or routers will not offer it. The 3D map is built from `map3d/`:

```sh
cd map3d
pnpm install
pnpm build
```

This writes `rtdash-map3d.js`, which is committed so the router needs no build step.

## License

[MIT](LICENSE). Bundled libraries are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
