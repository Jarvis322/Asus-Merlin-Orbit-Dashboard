# Asus-Merlin-Orbit-Dashboard

A dashboard tab for the **Asuswrt-Merlin** web interface: your network as a live 3D map, plus the settings you actually change, on one page. English and Turkish, light and dark.

![Overview with the 3D network map](docs/overview.png)

## Features

- **3D network map** (three.js): the router in the middle, one orbit per band, devices pushed outwards by weak signal, and particles that follow each Wi-Fi device's live download and upload speed. A flat 2D map is one click away.
- **Devices**: names, fixed IP addresses, blocking, schedules, Wake-on-LAN, new-device alerts, data used per Wi-Fi device.
- **Wi-Fi**: channels and QR codes. **Internet**: DNS, UPnP, port forwarding, speed test.
- **Router status**: CPU and Wi-Fi temperatures, new-firmware notice, OpenVPN and WireGuard tunnels.
- **History**: traffic, ping, CPU and memory.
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

## Optional integrations

Cards appear only when the router has the matching software:

| Card | Needs |
|---|---|
| Zapret | [zapret](https://github.com/bol-van/zapret) in `/opt/zapret` (see [Asus-Merlin-Zapret-GUI](https://github.com/Jarvis322/Asus-Merlin-Zapret-GUI)) |
| Upload speed limit (CAKE) | your own `/jffs/scripts/bufferbloat-control.sh` with `enable <rate>` and `disable` |
| Full backup | [BACKUPMON](https://github.com/ViktorJp/BACKUPMON) |
| Zapret backup | your own `/jffs/scripts/zapret-backup.sh` |

## Privacy and security

- The page sits behind the router login. Changes are sent as router service events and every argument is validated on the router.
- No telemetry and no code from the internet. The router pings `8.8.8.8` to measure latency. The speed test, when you start it, runs in your browser against `speed.cloudflare.com`.
- Phone notifications are off until you enter an ntfy address. Messages name the device, so use a long random topic and keep it secret.

## Development

The page is `dashboard.asp`, the router side is `rt-dashboard.sh` and `rt-settings.sh`. The 3D map is built from `map3d/`:

```sh
cd map3d
pnpm install
pnpm build
```

This writes `rtdash-map3d.js`, which is committed so the router needs no build step.

## License

[MIT](LICENSE). Bundled libraries are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
