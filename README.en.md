<p align="center"><img src="docs/images/icon.png" width="112" alt="Beacon icon"></p>

<h1 align="center">Beacon</h1>

<p align="center">Manage a ZTE U30 Pro pocket Wi-Fi running OpenWrt from your iPhone</p>

<p align="center"><a href="README.md">繁體中文</a> · <a href="README.zh-Hans.md">简体中文</a> · English · <a href="https://beacon.stelloras.com/en/">Website</a></p>

Beacon is a native iOS app. Check signal and data usage, switch SIM cards, lock bands, read and send texts, and change proxy nodes without opening the device's web page.
On your own Wi-Fi it talks to the device directly, with no third-party server in between. It comes in Traditional Chinese, Simplified Chinese and English, and supports dark mode.

|  Status  |  Network  |  Wi-Fi  |
| :---: | :---: | :---: |
| <img src="docs/images/en/home.png" width="240" alt="Status page"> | <img src="docs/images/en/network.png" width="240" alt="Network page"> | <img src="docs/images/en/wifi.png" width="240" alt="Wi-Fi settings"> |
| **SMS forwarding** | **Battery and charging** | **More** |
| <img src="docs/images/en/channel.png" width="240" alt="Forwarding service"> | <img src="docs/images/en/battery.png" width="240" alt="Battery and charging"> | <img src="docs/images/en/more.png" width="240" alt="More page"> |
| **Signal** | **System** | |
| <img src="docs/images/en/signal.png" width="240" alt="Signal"> | <img src="docs/images/en/system.png" width="240" alt="System"> | |

<p align="center"><sub>The screenshots use the app's built-in demo data. Open the demo from the sign-in page to try the app without a device.</sub></p>

## Features

- **Cellular**: signal, band and bandwidth; switch between built-in and external SIM cards; lock bands and cells; network mode, APN, roaming and TTL
- **Messages**: read and send texts; forward texts, calls and battery changes to Bark, PushPlus, ServerChan, Telegram, WeCom, DingTalk, email, SMS or a custom webhook
- **Proxy**: control Linker, OpenClash and Concord; choose nodes, test latency, and let chosen devices bypass the proxy
- **Wi-Fi**: change the name, password, security, channel and bandwidth; show a QR code; repeat another Wi-Fi network
- **Battery**: direct power, charge limit and battery history
- **Data**: plan usage and the last 30 days
- **Remote access**: connect through Tailscale when you are away from the device
- **Widgets**: data left, the last 7 days, signal and battery on the Home Screen and Lock Screen
- **System**: load and clock of each CPU core, memory, swap, storage and temperatures
- **Maintenance**: restart the device, switch to Android, see past Wi-Fi outages, create a diagnostic report

Anything that interrupts the network asks first and shows the old and new settings. If locking a band or cell leaves the device offline for 2 minutes, it restores the previous setting by itself. If the hotspot does not come back after a Wi-Fi change, that is undone too.

## Android and HarmonyOS

[Version 0.7.1 beta 3](https://github.com/Nan7Li/beacon/releases/tag/v0.7.1-beta.4) is available. It has no home screen widgets yet and has not been fully tested on real phones. It uses the same device plugin as the iPhone app.

- **Android** (7 or later): install [`Beacon-android.apk`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-android.apk). If you have beta 1 or beta 2, uninstall it first.
- **HarmonyOS** (7.0 or later): [`Beacon-harmonyos-unsigned.hap`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-harmonyos-unsigned.hap) is unsigned, so sign it with your own Huawei developer certificate first.

## Requirements

- A ZTE U30 Pro with the [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt) firmware. Other OpenWrt devices lack the interfaces Beacon needs.
- The F50 Pro (MU3356) runs the same firmware. Beacon handles its two external SIM cards and missing battery, but this has not been tested on a real F50 Pro. Please report how it goes in [Issues](../../issues). The older F50 is not supported.
- An iPhone with iOS 17 or later.
- A signing tool such as [Sideloadly](https://sideloadly.io). Apps signed with a free Apple ID must be signed again every 7 days.

## Installation

All files are in [Releases](../../releases).

### 1. Device plugin

Run this line on the device as root, over SSH or in the web page's terminal:

```sh
for u in beacon.stelloras.com testingcf.jsdelivr.net/gh/Nan7Li/beacon@dist; do wget -T 20 -O /tmp/beacon.sh https://$u/install.sh && sh /tmp/beacon.sh && break; done
```

It checks the firmware, downloads the plugin, verifies its signature and asks you to choose the app's password. To change the password later, run `beacon-setup` or open Services > Beacon on the device's web page.

If the download fails, get `beacon.apk` from Releases, copy it to `/tmp` on the device and run `apk add --no-network --allow-untrusted /tmp/beacon.apk && beacon-setup`. This skips the signature check, so only use the file from this repository's Releases.

### 2. iPhone app

Install `Beacon-unsigned.ipa` with your signing tool. It includes the widgets, so the tool must support App Groups. If it does not install, use `Beacon-no-widget-unsigned.ipa`.

### 3. Sign in

Connect the phone to the pocket Wi-Fi, open Beacon and enter:

| Field | Value |
| --- | --- |
| Local network | The device's address, for example `192.168.77.1` |
| Tailscale | Optional: the domain name or IP for remote access. Filled in by itself once remote access is set up |
| Password | The one you chose in step 1 |

### Optional: remote access

1. Run `apk add tailscale` on the device.
2. In the app, open More > Remote access, turn it on and sign in to Tailscale.
3. Install Tailscale on your iPhone and sign in with the same account.

The app then tries the hotspot address first and Tailscale second.

To use a domain name instead of an IP address, turn on "Connect by domain name" on the same page. The device gets an HTTPS certificate by itself. MagicDNS and HTTPS Certificates must be on under DNS in the Tailscale admin page. Certificates are listed publicly, so others can see the name, but they cannot connect.

### Upgrade and removal

- To upgrade the plugin, run the install command again. The password is kept.
- To remove it, run `apk del beacon`.

## Security

- The `u30app` account can only use the functions the app needs and cannot sign in over SSH. Do not sign in to the app as root.
- The app keeps its login in the phone's keychain and does not sync it to iCloud.
- The app talks to the device over HTTP, with no encryption beyond the Wi-Fi's own. Use it only on your own encrypted Wi-Fi, never expose the device's management interface to the internet, and use Tailscale when you are away.
- Tailscale reaches only the device itself, not the local network behind it.

## Before you use it

- **The app cannot switch back from Android.** Connect a computer to Android over ADB, run `mu300-next-boot linux` as root and restart.
- The Wi-Fi repeater, the widgets and WPA3 have not been fully tested on real hardware.
- Concord support has not been tested on real hardware either.

## Problems and ideas

In the app, open More > Diagnostic report, tap Copy report and paste it into [Issues](../../issues/new/choose). The report leaves out phone numbers, messages, passwords, IP addresses, network names and proxy nodes, and the app never uploads it by itself. If you cannot sign in, the sign-in page can create a report too.

## Credits

- [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt): the device firmware

This project is not affiliated with ZTE, Apple or Tailscale.

## License

**Free to use, but not commercially.** The source code is not public. The software is licensed under [PolyForm Noncommercial 1.0.0](LICENSE). In short, with the license text taking precedence:

- **Allowed**: personal use, study and research, and sharing it for noncommercial purposes. Include the license and copyright notice when you share it.
- **Not allowed**: any commercial purpose, such as selling it, charging to install it, preloading it on devices for sale, or including it in a paid product or service.

For commercial use, ask the author for permission in [Issues](../../issues) first.

Versions released under MIT up to December 31, 2026 remain under MIT.
