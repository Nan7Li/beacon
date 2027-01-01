<p align="center"><img src="docs/images/icon.png" width="112" alt="Beacon 图标"></p>

<h1 align="center">Beacon</h1>

<p align="center">用 iPhone 管理刷了 OpenWrt 的 ZTE U30 Pro 随身 WiFi</p>

<p align="center"><a href="README.md">繁體中文</a> · 简体中文 · <a href="README.en.md">English</a> · <a href="https://beacon.stelloras.com/">官网</a></p>

Beacon 是一个原生的 iOS App。看信号和流量、切换 SIM 卡、锁频段、收发短信、换代理节点，都不用再打开设备的网页。
它在你的 Wi-Fi 里直接和设备通信，不经过第三方服务器。支持繁体中文、简体中文和英文，也支持深色模式。

|  状态  |  网络  |  Wi-Fi 设置  |
| :---: | :---: | :---: |
| <img src="docs/images/zh-Hans/home.png" width="240" alt="状态页"> | <img src="docs/images/zh-Hans/network.png" width="240" alt="网络页"> | <img src="docs/images/zh-Hans/wifi.png" width="240" alt="Wi-Fi 设置"> |
| **转发渠道** | **电池与充电** | **更多** |
| <img src="docs/images/zh-Hans/channel.png" width="240" alt="转发渠道"> | <img src="docs/images/zh-Hans/battery.png" width="240" alt="电池与充电"> | <img src="docs/images/zh-Hans/more.png" width="240" alt="更多页"> |
| **信号** | **系统状态** | |
| <img src="docs/images/zh-Hans/signal.png" width="240" alt="信号"> | <img src="docs/images/zh-Hans/system.png" width="240" alt="系统状态"> | |

<p align="center"><sub>截图用的是 App 内置的示范数据。登录页可以直接打开示范，没有设备也能试用。</sub></p>

## 功能

- **蜂窝**：信号、频段和频宽，切换内置和外置 SIM 卡，锁频段和基站，网络模式，APN，漫游，TTL
- **短信**：收发短信；把短信、来电和电量变化转发到 Bark、PushPlus、Server 酱、Telegram、企业微信、钉钉、邮件、短信或自定义 Webhook
- **代理**：控制 Linker、OpenClash 和 Concord，选节点、测延迟，指定某台设备直连
- **Wi-Fi**：改名称、密码、加密方式、信道和频宽，显示二维码，中继其他 Wi-Fi
- **电池**：直供电模式，充电上限，电量记录
- **流量**：套餐用量和最近 30 天统计
- **远程访问**：不在设备旁边时，通过 Tailscale 连接
- **小组件**：在主屏幕和锁定屏幕看剩余流量、最近 7 天用量、信号和电量
- **系统状态**：CPU 每个核心的使用率和频率，内存、Swap、存储空间和温度
- **维护**：重启设备，切换到安卓系统，查看 Wi-Fi 断网记录，生成诊断报告

会断网的操作都要先确认，并列出改之前和改之后的设置。锁频段、锁基站后如果 2 分钟不能上网，设备会自己恢复原设置；改 Wi-Fi 后热点起不来，也会自动还原。

## 安卓和鸿蒙

[测试版 0.7.1 beta 3](https://github.com/Nan7Li/beacon/releases/tag/v0.7.1-beta.4) 可以下载了，还没有桌面小组件，也没有在真机上完整测过。设备端插件和 iPhone 版相同。

- **安卓**（7 以上）：安装 [`Beacon-android.apk`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-android.apk)。装过 beta 1 或 beta 2 的话，要先卸载旧版。
- **鸿蒙**（7.0 以上）：[`Beacon-harmonyos-unsigned.hap`](https://github.com/Nan7Li/beacon/releases/download/v0.7.1-beta.4/Beacon-harmonyos-unsigned.hap) 没有签名，要用自己的华为开发者证书签名后才能安装。

## 需要什么

- ZTE U30 Pro，刷好 [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt) 固件。其他 OpenWrt 设备没有所需的接口，不能用。
- F50 Pro（MU3356）用的是同一个固件，已按它的两张外置卡和无电池做了适配，但还没有实机测过。欢迎在 [Issues](../../issues) 反馈结果。旧款 F50 不支持。
- iOS 17 或更新版本的 iPhone。
- 签名工具，例如 [Sideloadly](https://sideloadly.io)。用免费 Apple ID 签名，每 7 天要重新签一次。

## 安装

文件都在 [Releases](../../releases)。

### 1. 设备端插件

在设备上以 root 执行这一行（用 SSH，或设备网页里的终端）：

```sh
for u in beacon.stelloras.com testingcf.jsdelivr.net/gh/Nan7Li/beacon@dist; do wget -T 20 -O /tmp/beacon.sh https://$u/install.sh && sh /tmp/beacon.sh && break; done
```

它会检查固件、下载插件、核对签名，再让你设置 App 的登录密码。之后要改密码，执行 `beacon-setup`，或打开设备网页的“服务 → Beacon”。

下载不了时，从 Releases 下载 `beacon.apk` 传到设备的 `/tmp`，再执行 `apk add --no-network --allow-untrusted /tmp/beacon.apk && beacon-setup`。这样不会核对签名，请只用本仓库 Releases 的文件。

### 2. iPhone App

用签名工具安装 `Beacon-unsigned.ipa`。它带小组件，需要签名工具支持 App Group。装不上时，改用 `Beacon-no-widget-unsigned.ipa`。

### 3. 登录

手机连上随身 WiFi，打开 Beacon，输入：

| 栏位 | 内容 |
| --- | --- |
| 局域网 | 设备的地址，例如 `192.168.77.1` |
| Tailscale | 选填，远程用的域名或 IP。设置好远程访问后会自动填好 |
| 密码 | 你在第 1 步设置的密码 |

### 选装：远程访问

1. 在设备上执行 `apk add tailscale`。
2. 在 App 的“更多 → 远程访问”打开开关，并登录 Tailscale。
3. 在 iPhone 上安装 Tailscale，用同一个账号登录。

之后 App 会先试热点的地址，连不到再走 Tailscale。

想用域名代替 IP，在同一页打开“用域名连接”，设备会自动申请 HTTPS 证书。要先在 Tailscale 管理页的 DNS 里开启 MagicDNS 和 HTTPS Certificates。证书是公开记录的，别人看得到这个域名，但连不进来。

### 升级和移除

- 升级插件：再执行一次安装命令，密码会保留。
- 移除插件：`apk del beacon`。

## 安全

- 账号 `u30app` 只能使用 App 需要的功能，不能 SSH 登录。请不要用 root 登录 App。
- App 的登录信息存在手机的钥匙串，不会同步到 iCloud。
- App 用 HTTP 连接设备，在 Wi-Fi 里没有额外加密。只在自己加密的 Wi-Fi 使用，不要把设备的管理接口开放到公网；远程时请走 Tailscale。
- Tailscale 只能连到设备本身，不能进入它后面的局域网。

## 注意

- **切换到安卓后，在 App 里换不回来。** 要用电脑连上安卓的 ADB，以 root 执行 `mu300-next-boot linux` 再重启。
- Wi-Fi 中继、小组件和 WPA3 还没有在真机上完整测过。
- Concord 的支持也还没有在真机上测过。

## 反馈问题和建议

在 App 的“更多 → 诊断报告”点“复制报告”，贴到 [Issues](../../issues/new/choose)。报告不含电话号码、短信、密码、IP 地址、Wi-Fi 名称和代理节点，App 也不会自己上传。登录不了时，登录页也可以生成报告。

## 致谢

- [kanoqwq/u30pro_openwrt](https://github.com/kanoqwq/u30pro_openwrt)：设备固件

本项目与 ZTE、Apple、Tailscale 无关。

## 许可证

**免费使用，禁止商用。** 本软件不公开源代码，按 [PolyForm Noncommercial 1.0.0](LICENSE) 许可证提供。以下是简单说明，以许可证原文为准：

- **可以**：个人使用、学习、研究，以及为非商业目的分享。分享时要附上许可证和版权声明。
- **不可以**：用于任何商业目的，例如出售、收费代装、预装在出售的设备上，或放进收费的产品和服务。

想商用，请先在 [Issues](../../issues) 联系作者取得许可。

2026 年 12 月 31 日以前按 MIT 发布的版本，仍按 MIT 授权。
