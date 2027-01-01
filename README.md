<p align="center"><img src="docs/images/icon.png" width="112" alt="Beacon 圖示"></p>

<h1 align="center">Beacon</h1>

<p align="center">用 iPhone 管理刷了 OpenWrt 的 ZTE U30 Pro 隨身 WiFi</p>

<p align="center">繁體中文 · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.en.md">English</a> · <a href="https://beacon.stelloras.com/zh-Hant/">官網</a></p>

Beacon 是一個原生的 iOS App。看信號和流量、切換 SIM 卡、鎖頻段、收發短信、換代理節點，都不用再打開設備的網頁。
它在你的 Wi-Fi 裡直接和設備通訊，不經過第三方伺服器。支援繁體中文、簡體中文和英文，也支援深色模式。

|  狀態  |  網絡  |  鎖頻段和基站  |  代理  |
| :---: | :---: | :---: | :---: |
| <img src="docs/images/home.png" width="200" alt="狀態頁"> | <img src="docs/images/network.png" width="200" alt="網絡頁"> | <img src="docs/images/locks.png" width="200" alt="鎖頻段和基站"> | <img src="docs/images/proxy.png" width="200" alt="代理頁"> |
| **短信** | **轉發渠道** | **電池與充電** | **流量** |
| <img src="docs/images/messages.png" width="200" alt="短信頁"> | <img src="docs/images/channel.png" width="200" alt="轉發渠道"> | <img src="docs/images/battery.png" width="200" alt="電池與充電"> | <img src="docs/images/traffic.png" width="200" alt="流量統計"> |
| **Wi-Fi 設定** | **Wi-Fi 中繼** | **遠程訪問** | **深色模式** |
| <img src="docs/images/wifi.png" width="200" alt="Wi-Fi 密碼和二維碼"> | <img src="docs/images/relay.png" width="200" alt="Wi-Fi 中繼"> | <img src="docs/images/remote.png" width="200" alt="遠程訪問"> | <img src="docs/images/home-dark.png" width="200" alt="深色模式"> |
| **信號** | **系統狀態** | | |
| <img src="docs/images/signal.png" width="200" alt="信號"> | <img src="docs/images/system.png" width="200" alt="系統狀態"> | | |

<p align="center"><sub>截圖用的是 App 內建的示範資料。登入頁點「先看看示範」，沒有設備也能試用。</sub></p>

## 功能

- **蜂窩**：信號、頻段和頻寬，切換內置和外置 SIM 卡，鎖頻段和基站，網絡模式，APN，漫遊，TTL
- **短信**：收發短信；把短信、來電和電量變化轉發到 Bark、PushPlus、Server 醬、Telegram、企業微信、釘釘、郵件、短信或自訂 Webhook
- **代理**：控制 Linker、OpenClash 和 Concord，選節點、測延遲，指定某台設備直連
- **Wi-Fi**：改名稱、密碼、加密方式、信道和頻寬，顯示二維碼，中繼其他 Wi-Fi
- **電池**：直供電模式，充電上限，電量記錄
- **流量**：套餐用量和最近 30 天統計
- **遠程訪問**：不在設備旁邊時，透過 Tailscale 連接
- **小組件**：在主畫面和鎖定畫面看剩餘流量、最近 7 天用量、信號和電量
- **系統狀態**：CPU 每個核心的使用率和頻率，記憶體、Swap、存儲空間和溫度
- **維護**：重啟設備，切換到安卓系統，查看 Wi-Fi 斷網記錄，產生診斷報告

會斷網的操作都要先確認，並列出改之前和改之後的設定。鎖頻段、鎖基站後如果 2 分鐘不能上網，設備會自己恢復原設定；改 Wi-Fi 後熱點起不來，也會自動還原。

## 安卓和鴻蒙

[測試版 0.7.1 beta 3](https://github.com/Nan7Li/beacon/releases/tag/v0.7.1-beta.4) 可以下載了，還沒有桌面小組件，也沒有在真機上完整測過。設備端插件和 iPhone 版相同。

- **安卓**（7 以上）：安裝 [`Beacon-android.apk`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-android.apk)。裝過 beta 1 或 beta 2 的話，要先移除舊版。
- **鴻蒙**（7.0 以上）：[`Beacon-harmonyos-unsigned.hap`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-harmonyos-unsigned.hap) 沒有簽名，要用自己的華為開發者證書簽名後才能安裝。

## 需要什麼

- ZTE U30 Pro，刷好 [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt) 固件。其他 OpenWrt 設備沒有所需的接口，不能用。
- F50 Pro（MU3356）用的是同一個固件，已按它的兩張外置卡和無電池做了適配，但還沒有實機測過。歡迎在 [Issues](../../issues) 回報結果。舊款 F50 不支持。
- iOS 17 或更新版本的 iPhone。
- 簽名工具，例如 [Sideloadly](https://sideloadly.io)。用免費 Apple ID 簽名，每 7 天要重新簽一次。

## 安裝

檔案都在 [Releases](../../releases)。

### 1. 設備端插件

在設備上以 root 執行這一行（用 SSH，或設備網頁裡的終端）：

```sh
for u in beacon.stelloras.com testingcf.jsdelivr.net/gh/Nan7Li/beacon@dist; do wget -T 20 -O /tmp/beacon.sh https://$u/install.sh && sh /tmp/beacon.sh && break; done
```

它會檢查固件、下載插件、核對簽名，再讓你設定 App 的登入密碼。之後要改密碼，執行 `beacon-setup`，或打開設備網頁的「服務 → Beacon」。

下載不了時，從 Releases 下載 `beacon.apk` 傳到設備的 `/tmp`，再執行 `apk add --no-network --allow-untrusted /tmp/beacon.apk && beacon-setup`。這樣不會核對簽名，請只用本倉庫 Releases 的檔案。

### 2. iPhone App

用簽名工具安裝 `Beacon-unsigned.ipa`。它帶小組件，需要簽名工具支持 App Group。裝不上時，改用 `Beacon-no-widget-unsigned.ipa`。

### 3. 登入

手機連上隨身 WiFi，打開 Beacon，輸入：

| 欄位 | 內容 |
| --- | --- |
| 局域網 | 設備的地址，例如 `192.168.77.1` |
| Tailscale | 選填，遠程用的域名或 IP。設定好遠程訪問後會自動填好 |
| 密碼 | 你在第 1 步設定的密碼 |

### 選裝：遠程訪問

1. 在設備上執行 `apk add tailscale`。
2. 在 App 的「更多 → 遠程訪問」打開開關，並登入 Tailscale。
3. 在 iPhone 上安裝 Tailscale，用同一個帳號登入。

之後 App 會先試熱點的地址，連不到再走 Tailscale。

想用域名代替 IP，在同一頁打開「用域名連接」，設備會自動申請 HTTPS 證書。要先在 Tailscale 管理頁的 DNS 裡開啟 MagicDNS 和 HTTPS Certificates。證書是公開記錄的，別人看得到這個域名，但連不進來。

### 升級和移除

- 升級插件：再執行一次安裝命令，密碼會保留。
- 移除插件：`apk del beacon`。

## 安全

- 帳號 `u30app` 只能使用 App 需要的功能，不能 SSH 登入。請不要用 root 登入 App。
- App 的登入資料存在手機的鑰匙圈，不會同步到 iCloud。
- App 用 HTTP 連接設備，在 Wi-Fi 裡沒有額外加密。只在自己加密的 Wi-Fi 使用，不要把設備的管理接口開放到公網；遠程時請走 Tailscale。
- Tailscale 只能連到設備本身，不能進入它後面的局域網。

## 注意

- **切換到安卓後，在 App 裡換不回來。** 要用電腦連上安卓的 ADB，以 root 執行 `mu300-next-boot linux` 再重啟。
- Wi-Fi 中繼、小組件和 WPA3 還沒有在真機上完整測過。
- Concord 的支援也還沒有在真機上測過。

## 回報問題和建議

在 App 的「更多 → 診斷報告」點「複製報告」，貼到 [Issues](../../issues/new/choose)。報告不含電話號碼、短信、密碼、IP 地址、Wi-Fi 名稱和代理節點，App 也不會自己上傳。登入不了時，登入頁也可以產生報告。

## 致謝

- [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt)：設備固件

本專案與 ZTE、Apple、Tailscale 無關。

## 授權

**免費使用，禁止商用。** 本軟件不公開原始碼，按 [PolyForm Noncommercial 1.0.0](LICENSE) 授權提供。以下是簡單說明，以授權原文為準：

- **可以**：個人使用、學習、研究，以及為非商業目的分享。分享時要附上授權檔和版權聲明。
- **不可以**：用於任何商業目的，例如出售、收費代裝、預裝在出售的設備上，或放進收費的產品和服務。

想商用，請先在 [Issues](../../issues) 聯絡作者取得許可。

2026 年 12 月 31 日以前按 MIT 發佈的版本，仍按 MIT 授權。
