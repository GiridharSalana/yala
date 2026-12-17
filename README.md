# Yala

<div align="center">
  <img src="assets/images/app_logo_transparent.png" width="120" alt="Yala logo" />
  <h2>OpenWrt & LuCI router manager</h2>

  <p>
    <strong>Personal Android fork</strong> maintained by
    <a href="https://github.com/GiridharSalana">@GiridharSalana</a>.
    Based on <a href="https://github.com/nightcodex7/yala">nightcodex7/yala</a>
    (GPL-3.0). Install signed APKs from
    <a href="https://github.com/GiridharSalana/yala/releases">GitHub Releases</a>
    — not on Play Store or F-Droid.
  </p>

  [![Release](https://img.shields.io/github/v/release/GiridharSalana/yala?style=for-the-badge&logo=github&label=Release)](https://github.com/GiridharSalana/yala/releases/latest)
  [![Downloads](https://img.shields.io/github/downloads/GiridharSalana/yala/total.svg?style=for-the-badge&logo=github&color=blue&label=Downloads)](https://github.com/GiridharSalana/yala/releases)
  [![CI](https://img.shields.io/github/actions/workflow/status/GiridharSalana/yala/ci.yml?branch=main&style=for-the-badge&label=CI)](https://github.com/GiridharSalana/yala/actions/workflows/ci.yml)
  [![Android](https://img.shields.io/badge/Android-8.0%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/GiridharSalana/yala/releases/latest)
  [![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg?style=for-the-badge)](LICENSE)
  [![OpenWrt](https://img.shields.io/badge/OpenWrt-19.07--25.x-1589F0?style=for-the-badge&logo=openwrt&logoColor=white)](https://openwrt.org)

  <br><br>

  <a href="https://github.com/GiridharSalana/yala/releases/latest">
    <img src="store-badges/github.webp" alt="Download latest APK on GitHub Releases" height="60" />
  </a>

  <p><sub>Upstream project &amp; iOS builds:
  <a href="https://github.com/nightcodex7/yala">nightcodex7/yala</a></sub></p>

  <br>

  <h3>Dashboard Preview (Light & Dark Theme)</h3>
  <p>
    <img src="assets/screenshots/01_openwrt-router-dashboard-light-mode.jpeg" width="340" alt="YALA OpenWrt Dashboard Light Mode" />
    &nbsp;&nbsp;&nbsp;&nbsp;
    <img src="assets/screenshots/02_openwrt-router-dashboard-dark-mode.jpeg" width="340" alt="YALA OpenWrt Dashboard Dark Mode" />
  </p>
</div>

<br>

**Yala** is an open-source mobile client for managing OpenWrt routers. It connects directly to your router using LuCI JSON-RPC, ubus, and standard OpenWrt system services, allowing you to monitor real-time bandwidth, manage connected devices, run network diagnostics, configure wireless radios, inspect storage, and update packages from your phone or tablet.

### This fork vs upstream

| | **This repo** (`GiridharSalana/yala`) | **Upstream** (`nightcodex7/yala`) |
|---|----------------------------------------|-----------------------------------|
| **Purpose** | Personal builds for my own routers | Community / store releases |
| **Android package** | `com.giridharsalana.yala` | Upstream application ID |
| **Install** | [GitHub Releases](https://github.com/GiridharSalana/yala/releases) (CI-signed APK) | GitHub, F-Droid, Play Store, etc. |
| **Extras here** | Splash auto-login, wireless tab badge, fork branding & update checks | Canonical feature set |

> [!IMPORTANT]
> Bug reports and feature ideas for **Yala itself** are best filed on [nightcodex7/yala](https://github.com/nightcodex7/yala/issues). Use this repo for fork-specific build or packaging issues only.

---

## Supported Devices & Compatibility

**What I build and install from this repo:** Android phones and tablets (Android 8.0+), including Chromebooks via the Android runtime.

The codebase still includes iOS targets from upstream, but **this fork does not publish iOS IPAs**. For iOS beta builds, use [upstream releases](https://github.com/nightcodex7/yala/releases).

- **Smartphones & tablets:** Responsive layouts for phones, tablets, and foldables.
- **Chromebooks:** Supported through the ChromeOS Android runtime.

> [!NOTE]
> Native desktop OS builds (Windows, macOS, Linux) are out of scope; ChromeOS Android apps are supported.

---

## Key Features

| Area | What You Can Do |
|---|---|
| **Router Discovery & Auth** | LAN subnet scanner (`Find Routers`), multi-router profiles, KeyStore/Keychain vault, `/ubus` & `/cgi-bin/luci/admin/ubus` fallback |
| **Dashboard & System Health** | Live CPU, RAM, Swap, flash/USB storage gauges, throughput chart, interface cards, and SoC/Wi-Fi thermal sensors |
| **Clients & Bandwidth Monitor** | Unified DHCP + ARP + Wi-Fi + Dumb AP clients, live wired (`conntrack`) & Wi-Fi speeds, `nlbwmon` history & protocol stats, per-device speed caps |
| **Wireless & Guest Wi-Fi** | 2.4/5/6 GHz radios, station signal/bitrate list, MAC ACLs with lockout guard, 1-tap isolated Guest Wi-Fi, Wi-Fi QR sharing |
| **AdGuard Home** | Multi-instance DNS control, filter lists, top domains/clients, protection timer, and `/etc/config/dhcp` DNS redirect setup |
| **VPN & Tunneling** | WireGuard peers & handshakes, OpenVPN, Tailscale mesh/exit nodes, NextDNS, and Cloudflare Tunnels (`cloudflared`) |
| **SQM / QoS & Firewall** | Cake / FQ-CoDel bufferbloat tuning, hardware/software flow-offloading warnings, zones, traffic rules, and port forwarding (`fw3`/`fw4`) |
| **Parental Controls** | Device profiles with avatars, scheduled WAN block windows, domain blocking, and instant bypass toggles |
| **Package Manager (OPKG & APK)** | Auto-detects `opkg` (19.07–23.05) and `apk` (24.10–25.x+), searches feeds, updates/upgrades packages, and finds `luci-app-*` modules |
| **SSH Terminal & Logs** | Persistent `xterm` SSH shell with shortcuts/snippets, plus live `logread` syslog and `dmesg` kernel log viewer |
| **Firmware & Backups** | Official OpenWrt sysupgrade checks & SHA256-verified flashing, redacted JSON config export, backup/restore validation, MTD dump |
| **Advanced Reboot & Access** | Dual-partition boot switching (U-Boot / UBI), ACPI power-off, and read-only RPC/SSH/account permission inspector |
| **Network Diagnostics** | Router-side WAN speed test, ping, traceroute, DNS lookup, ARP, routing tables, conntrack table, and diagnostic export |
| **UI & Localization** | Material 3 / Material You dynamic color, Light/Dark themes, tablet/foldable layouts, and 12 languages |

<details>
<summary><b>Show Full Feature Breakdown</b></summary>
<br>

### Router Discovery, Profiles & Authentication

- **LAN Router Discovery:** Scan the active local Wi-Fi or LAN subnet (`Find Routers`) from the login or router management screens to auto-fill router addresses.
- **Multi-Router Profiles:** Save multiple routers (main gateway, Dumb APs, test routers) with separate credentials and connection preferences.
- **Encrypted Local Vault:** Credentials and session tokens are stored locally using Android KeyStore or Apple iOS Keychain via `flutter_secure_storage`.
- **Legacy & Modern RPC Support:** Works across OpenWrt 19.07 through 25.x with automatic fallback across `/ubus`, `/cgi-bin/luci/admin/ubus`, `/cgi-bin/luci/rpc/auth`, and CGI `sysauth`/`stok` login flows, over HTTP or HTTPS (including custom ports and self-signed local certs).

### Dashboard, Vitals & Thermal Monitoring

- **System Gauges & Uptime:** Live CPU load, RAM breakdown (used/free/buffered/cached), Swap, and root/overlay storage usage.
- **Real-Time Interface Charts:** Live `luci-bwc` (`getRealtimeStats`) throughput graphs across selectable WAN/LAN interfaces.
- **Hardware Thermal Sensors:** Reads `/sys/class/hwmon` and `/sys/class/thermal` via `luci.temp-status`, `file.exec`, or `file.read`, with guided one-tap setup for `/usr/libexec/rpcd/luci.temp-status` and clear `Sensors Offline` reporting when Wi-Fi radio sensors (such as `ath10k_hwmon`) are asleep because wireless interfaces are disabled.

### Connected Clients, Bandwidth Monitor & Speed Throttling

- **Unified Device List:** Combines DHCP leases, ARP entries, wireless station stats, static leases, OUI/hostname fingerprinting, and IPv6 addresses, including Dumb AP clients.
- **Live Wired & Wireless Traffic:** Wireless clients use AP station counters while wired LAN devices track live per-flow deltas from `/proc/net/nf_conntrack` (or `/proc/net/ip_conntrack`), escalating automatically when router conntrack tables exceed `file.read`'s 4 KB page cap.
- **Usage Stats (`nlbwmon`):** Shows current and archived accounting cycles, per-device and per-protocol breakdowns, IPv4/IPv6 splits, and an in-app `luci-app-nlbwmon` installer with preflight flash space and RPC permission checks.
- **Per-Device Speed Limits:** Set per-MAC download/upload caps with automatic `tc-tiny` / `kmod-sched-core` preflight checks, flow-offloading warnings, and a central throttling summary view.

### Wireless Networks, Access Control & Guest Wi-Fi

- **Multi-Band Radios:** Inspect 2.4 GHz, 5 GHz, and 6 GHz radios, channels, widths, transmit power, and connected stations (dBm, RX/TX bitrates).
- **MAC Filtering with Self-Guard:** Manage allowlists/denylists per SSID without accidentally locking out the managing phone.
- **Isolated Guest Wi-Fi & QR Codes:** Create guest SSIDs with client isolation (`ap_isolate=1`) and firewall isolation, and generate Wi-Fi QR codes for guests.

### AdGuard Home DNS Management

- **Local or External Instances:** Manage AdGuard Home running on the router or on a separate host, with per-instance encrypted credentials.
- **DNS Topology & DHCP Integration:** Visualizes client → AdGuard Home → upstream DNS routing and offers one-tap configuration/revert for `/etc/config/dhcp` DNS forwarding.
- **Filtering & Stats:** Toggle protection, pause blocking temporarily, edit blocklists/allowlists and custom rules, and review top queried/blocked domains.

### VPN, Tunneling & Smart Queue Management (SQM)

- **Tunnel Monitoring:** View status, handshakes, endpoints, and traffic for WireGuard, OpenVPN, Tailscale, NextDNS, and `cloudflared`.
- **SQM / Bufferbloat Control:** Configure `cake` and `fq_codel` queues per interface with link-layer overhead tuning, live telemetry, `luci-app-sqm` install checks, and warnings when firewall software/hardware flow offloading bypasses `tc` shaping.

### Package Manager, Services, Cron & DDNS

- **OPKG & APK Support:** Automatically switches between `opkg` and `apk` depending on the OpenWrt release, with search, feed updates, `Upgrade All`, and `luci-app-*` discovery.
- **Services, Cron & DDNS:** Control `procd` / `/etc/init.d/` scripts, edit `/etc/crontabs/root`, and trigger or inspect Dynamic DNS updates.

### Parental Controls, SSH Terminal & Logs

- **Parental Controls:** Group devices into profiles, enforce scheduled WAN access blocks and domain filters, or toggle temporary bypasses.
- **SSH Console:** Full `xterm` interactive shell with quick modifier/navigation keys (Tab, Ctrl+C, arrows), risk labels, and importable/exportable command snippets.
- **System & Kernel Logs:** Read `logread` and `dmesg` buffers with BusyBox fallbacks, severity filters, quick top/bottom jump, and clipboard copy.

### Firmware Upgrade Center, Backups, Advanced Reboot & Diagnostics

- **Firmware Upgrades:** Queries official OpenWrt sysupgrade metadata for your board target, checks preserved config and storage impact, verifies SHA256 hashes, and runs sysupgrade.
- **Config Export & Partitions:** Export privacy-redacted JSON snapshots, validate `.tar.gz` backups before restore, inspect `sysupgrade -l` preserved files, and dump `mtdblock` partitions.
- **Advanced Reboot & Account Inspector:** Switch dual-boot U-Boot (`boot_part`, `DualImageFlag`) or UBI slots safely, trigger ACPI power-off where supported, and inspect active RPC/SSH permissions in read-only mode.
- **Router Diagnostics:** Run router-side WAN speed tests, ping, traceroute, DNS lookup, ARP/route/conntrack inspection, and copy formatted diagnostic reports.

### Safety Guardrails & Design

- **Device Profiling:** Group household devices under customizable profiles.
- **Automated Access Windows:** Enforce firewall blocking rules during scheduled restriction hours (such as study or bedtime) and restore access automatically.
- **Domain Filtering & Overrides:** Filter specific domains per profile or toggle instant unrestricted bypass overrides when needed.

### System Services, Cron & Dynamic DNS (DDNS)

- **Services Control:** View active `procd` daemons and `/etc/init.d/` startup scripts; start, stop, restart, enable, or disable services remotely.
- **Cron Scheduler:** View, add, edit, or delete scheduled crontab jobs (`/etc/crontabs/root`).
- **Dynamic DNS:** Monitor DDNS sync status, trigger forced IP updates, and view service status.
- **Optional SSH Service:** Connect via SSH for advanced router maintenance and SoC thermal sensor monitoring.

### Firmware Upgrade Center

- **Official OpenWrt Upgrade Checks:** Directly query official OpenWrt release APIs to check for available stable and snapshot updates matching your router's board target and architecture.
- **Preservation & Impact Review:** Inspect retained configuration files, review disk space impact, and examine package changes prior to flashing.
- **Safe Sysupgrade Flashing:** Download, verify SHA256 checksums, and flash official sysupgrade firmware directly from the mobile app with safety validations.

### Storage, Partitions & Backup/Restore

- **Storage Breakdown:** Inspect disk space usage across root `/`, `/overlay`, `/tmp`, and mounted external USB drives.
- **JSON Config Export:** Export clean JSON snapshots of router configuration (firewall, DHCP, Wi-Fi, DDNS) with intelligent privacy redactions to protect credentials and private keys.
- **Pre-Restore Validation:** Validates gzip headers (`0x1F 0x8B`) and `tar` archive structures before uploading to prevent corrupt backup restores.
- **Preserved File Viewer:** Inspect files marked for retention during sysupgrade operations (`sysupgrade -l`).
- **MTD Partition Dumper:** Save binary `mtdblock` partition images directly from `/proc/mtd`.
- **System Maintenance:** Trigger remote system reboot or clean factory reset (`firstboot -y`).

### Network Diagnostics Suite

- **Router WAN Speed Test:** Native router-side speed test engine with multi-stage sampling to benchmark accurate WAN throughput directly from the gateway, bypassing mobile Wi-Fi limitations.
- **Router-Side Ping:** Send ICMP ECHO_REQUEST packets directly from the router to any target IP or hostname with packet count selection, IPv6 toggle, and live min/avg/max latency calculation.
- **Visual Traceroute:** Trace network hops from the router with customizable hop limits and IPv6 support.
- **DNS Lookup / NSLookup:** Test domain name resolution against default upstream resolvers or custom DNS servers.
- **Routes, ARP & Conntrack:** Inspect kernel routing tables, active ARP neighbor caches, and live network connection tracking entries.
- **One-Tap Diagnostic Export:** Generate and copy clean, formatted diagnostic summaries for easy troubleshooting and sharing.

### Safety Guardrails & Atomic Rollbacks

- **Self-Device Guard:** Automatically detects the managing phone's local IP and MAC address to prevent accidental self-lockouts during access rule changes.
- **Atomic UCI Rollback:** Automatically executes `uci revert` across target configuration files if an intermediate multi-step RPC request fails.

### Adaptive Design, Theming & Localization

- **Material 3 & Material You:** Dynamic wallpaper-extracted color palettes on supported Android devices, along with the signature Yala Amber theme.
- **Theme Modes:** Full Light and Dark mode support.
- **Responsive UI Revamps:** Redesigned wizards, cleaner dialog layouts, improved responsiveness across various screen sizes, and performance optimizations.
- **Localization:** Available in English, German, Spanish, French, Indonesian, Portuguese, Brazilian Portuguese, Russian, and Chinese with extended coverage.
- **Tablet & Foldable Optimization:** Responsive two-column and three-column layouts designed for tablets, foldables, and Chromebooks.

</details>

---

## Screenshots


<div align="center">
  <p><b>Explore full resolution screenshots of Yala features:</b></p>
</div>

<table>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Dashboard (Light)</b><br/><br/>
      <img src="assets/screenshots/01_openwrt-router-dashboard-light-mode.jpeg" width="165" alt="OpenWrt Router Dashboard Light Mode"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Dashboard (Dark)</b><br/><br/>
      <img src="assets/screenshots/02_openwrt-router-dashboard-dark-mode.jpeg" width="165" alt="OpenWrt Router Dashboard Dark Mode"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Connected Clients</b><br/><br/>
      <img src="assets/screenshots/03_openwrt-connected-clients-device-control.jpeg" width="165" alt="OpenWrt Connected Clients and Device Control"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Bandwidth Monitor (Live)</b><br/><br/>
      <img src="assets/screenshots/04_openwrt-live-bandwidth-monitor-traffic.jpeg" width="165" alt="OpenWrt Live Bandwidth Monitor"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Wireless &amp; Wi-Fi</b><br/><br/>
      <img src="assets/screenshots/05_openwrt-wifi-wireless-ssid-management.jpeg" width="165" alt="OpenWrt Wi-Fi and SSID Management"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Firewall &amp; Security</b><br/><br/>
      <img src="assets/screenshots/06_openwrt-firewall-nftables-security-zones.jpeg" width="165" alt="OpenWrt Firewall and Security"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Parental Controls</b><br/><br/>
      <img src="assets/screenshots/07_openwrt-parental-controls-dns-filtering.jpeg" width="165" alt="OpenWrt Parental Controls and DNS Filtering"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Package Manager (APK / OPKG)</b><br/><br/>
      <img src="assets/screenshots/08_openwrt-apk-opkg-package-manager.jpeg" width="165" alt="OpenWrt APK and OPKG Package Manager"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Network Diagnostics</b><br/><br/>
      <img src="assets/screenshots/09_openwrt-network-diagnostics-dns-benchmark.jpeg" width="165" alt="OpenWrt Network Diagnostics and DNS Benchmark"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Usage Stats (nlbwmon)</b><br/><br/>
      <img src="assets/screenshots/10_openwrt-bandwidth-usage-statistics-nlbwmon.jpeg" width="165" alt="OpenWrt Bandwidth Usage Statistics"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Bandwidth Throttling</b><br/><br/>
      <img src="assets/screenshots/11_openwrt-per-device-bandwidth-throttling-qos.jpeg" width="165" alt="OpenWrt Per-Device Bandwidth Throttling"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>SSH Console</b><br/><br/>
      <img src="assets/screenshots/12_openwrt-ssh-terminal-console-shell.jpeg" width="165" alt="OpenWrt Interactive SSH Terminal Console"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Network Interfaces</b><br/><br/>
      <img src="assets/screenshots/13_openwrt-network-interfaces-wan-lan-status.jpeg" width="165" alt="OpenWrt WAN and LAN Network Interfaces"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>DSA Switch &amp; VLANs</b><br/><br/>
      <img src="assets/screenshots/14_openwrt-dsa-switch-topology-vlan-ports.jpeg" width="165" alt="OpenWrt DSA Switch Topology and VLAN Ports"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>System &amp; Thermals</b><br/><br/>
      <img src="assets/screenshots/15_openwrt-system-cpu-ram-temperature-monitor.jpeg" width="165" alt="OpenWrt System Memory Load and Temperature Monitor"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Real-Time Metrics</b><br/><br/>
      <img src="assets/screenshots/16_openwrt-realtime-cpu-ram-throughput-charts.jpeg" width="165" alt="OpenWrt Real-Time CPU RAM and Throughput Charts"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Storage Monitor</b><br/><br/>
      <img src="assets/screenshots/17_openwrt-storage-usb-ssd-overlay-monitor.jpeg" width="165" alt="OpenWrt Storage Overlay and USB SSD Monitor"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>DHCP &amp; DNS (DoH)</b><br/><br/>
      <img src="assets/screenshots/18_openwrt-dhcp-leases-dnsmasq-doh-settings.jpeg" width="165" alt="OpenWrt DHCP Leases and Dnsmasq DNS Settings"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Firewall Zones &amp; NAT</b><br/><br/>
      <img src="assets/screenshots/19_openwrt-firewall-zones-port-forwarding-rules.jpeg" width="165" alt="OpenWrt Firewall Zones and Port Forwarding"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>VPN &amp; Tunneling</b><br/><br/>
      <img src="assets/screenshots/20_openwrt-tailscale-vpn-cloudflare-tunnel.jpeg" width="165" alt="OpenWrt Tailscale VPN and Cloudflare Tunnel"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Firmware &amp; Backup Center</b><br/><br/>
      <img src="assets/screenshots/21_openwrt-firmware-sysupgrade-backup-restore.jpeg" width="165" alt="OpenWrt Firmware Upgrade and Backup Center"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>One-Tap SQM Install</b><br/><br/>
      <img src="assets/screenshots/22_openwrt-one-tap-sqm-package-installer.jpeg" width="165" alt="OpenWrt One-Tap SQM Package Installation"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Services &amp; Cron Jobs</b><br/><br/>
      <img src="assets/screenshots/23_openwrt-procd-services-init-cron-jobs.jpeg" width="165" alt="OpenWrt Procd Services Init Scripts and Cron Jobs"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>System &amp; Kernel Logs</b><br/><br/>
      <img src="assets/screenshots/24_openwrt-system-kernel-logs-viewer.jpeg" width="165" alt="OpenWrt System and Kernel Log Viewer"/>
    </td>
  </tr>
  <tr>
    <td width="25%" align="center" valign="top">
      <b>Login &amp; LAN Discovery</b><br/><br/>
      <img src="assets/screenshots/25_openwrt-router-login-lan-auto-discovery.jpeg" width="165" alt="OpenWrt Router Login and LAN Auto Discovery"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Dashboard Modules</b><br/><br/>
      <img src="assets/screenshots/26_openwrt-dashboard-modules-services-overview.jpeg" width="165" alt="OpenWrt Dashboard Modules Overview"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Settings &amp; Themes</b><br/><br/>
      <img src="assets/screenshots/27_openwrt-material-you-theme-dashboard-settings.jpeg" width="165" alt="Material You Theme and Dashboard Settings"/>
    </td>
    <td width="25%" align="center" valign="top">
      <b>Router Capabilities</b><br/><br/>
      <img src="assets/screenshots/28_openwrt-router-capabilities-rpc-settings.jpeg" width="165" alt="OpenWrt Router Capabilities and RPC Settings"/>
    </td>
  </tr>
  <tr>
    <td colspan="2" width="50%" align="center" valign="top">
      <b>More Tools Menu</b><br/><br/>
      <img src="assets/screenshots/29_openwrt-more-tools-router-management-menu.jpeg" width="165" alt="OpenWrt More Tools and Management Menu"/>
    </td>
    <td colspan="2" width="50%" align="center" valign="top">
      <b>About &amp; License</b><br/><br/>
      <img src="assets/screenshots/30_openwrt-about-gplv3-license-credits.jpeg" width="165" alt="Yet Another LuCI App About and GPLv3 License"/>
    </td>
  </tr>
</table>

<br>

<details>
  <summary><b>Show More Tablet &amp; Large Screen Screenshots (8 Views)</b></summary>
  <br>
  <p>Yala automatically adapts its layout on tablets, iPads, foldables, and Chromebooks to take full advantage of wider screens:</p>
  <table>
    <tr>
      <td width="50%" align="center" valign="top">
        <b>Dashboard (Dark Mode Tablet Layout)</b><br/><br/>
        <img src="assets/screenshots/Tab/01_openwrt-tablet-router-dashboard-dark-mode.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet OpenWrt Router Dashboard Dark Mode"/>
      </td>
      <td width="50%" align="center" valign="top">
        <b>Connected Clients &amp; Device Control</b><br/><br/>
        <img src="assets/screenshots/Tab/02_openwrt-tablet-connected-clients-device-control.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Connected Clients and Device Control"/>
      </td>
    </tr>
    <tr>
      <td width="50%" align="center" valign="top">
        <b>Live Bandwidth Monitor</b><br/><br/>
        <img src="assets/screenshots/Tab/03_openwrt-tablet-live-bandwidth-monitor-traffic.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Live Bandwidth Monitor"/>
      </td>
      <td width="50%" align="center" valign="top">
        <b>Wireless Overview &amp; Multi-Radio Management</b><br/><br/>
        <img src="assets/screenshots/Tab/04_openwrt-tablet-wifi-wireless-ssid-management.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Wi-Fi and Wireless Management"/>
      </td>
    </tr>
    <tr>
      <td width="50%" align="center" valign="top">
        <b>Firewall &amp; Security (fw4 / nftables)</b><br/><br/>
        <img src="assets/screenshots/Tab/05_openwrt-tablet-firewall-nftables-security-zones.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Firewall and Security Zones"/>
      </td>
      <td width="50%" align="center" valign="top">
        <b>Parental Controls &amp; DNS Filtering</b><br/><br/>
        <img src="assets/screenshots/Tab/06_openwrt-tablet-parental-controls-dns-filtering.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Parental Controls"/>
      </td>
    </tr>
    <tr>
      <td width="50%" align="center" valign="top">
        <b>Package Manager (OPKG &amp; APK Updates)</b><br/><br/>
        <img src="assets/screenshots/Tab/07_openwrt-tablet-opkg-package-manager-updates.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet OPKG Package Manager"/>
      </td>
      <td width="50%" align="center" valign="top">
        <b>Network Diagnostics &amp; Routing Table</b><br/><br/>
        <img src="assets/screenshots/Tab/08_openwrt-tablet-network-diagnostics-routes-arp.png" width="480" style="max-width: 100%; height: auto;" alt="Tablet Network Diagnostics and Routing Table"/>
      </td>
    </tr>
  </table>
</details>

<br>

<div align="center">
  <p><i>Browse <a href="assets/screenshots/">assets/screenshots/</a> to view the full resolution collection of screenshots.</i></p>
</div>

---

## Repository Structure

<details>
<summary><b>Show Directory Layout</b></summary>
<br>

```
yala/
├── .github/                   # CI & Release workflow (validate + tag releases)
├── android/                   # Android native platform code & signing configs
├── assets/                    # Static app assets
│   ├── fonts/                 # Bundled Geist & Geist Mono font families (FOSS)
│   ├── icons/                 # App launcher icons
│   ├── images/                # Brand graphics & logos
│   ├── mock/                  # Mock diagnostic data for reviewer mode
│   └── screenshots/           # Phone and Tab/ tablet screenshots
├── docs/                      # AltStore & SideStore installation guide
├── fastlane/                  # Google Play & F-Droid store metadata and changelogs
├── fdroid-metadata/           # F-Droid build metadata
├── ios/                       # iOS/iPadOS runner & Podfile configurations
├── lib/                       # Flutter application source
│   ├── config/                # App configuration, flavors, constants & routes
│   ├── design/                # LuciTheme, Material 3 tokens, breakpoints & typography
│   ├── l10n/                  # ARB localization files (12 locales)
│   ├── models/                # Core data models (Client, Interface, Router, etc.)
│   ├── modules/               # Feature modules
│   │   ├── account_access/    # Read-only router account, RPC permission & SSH inspector
│   │   ├── adguard_home/      # AdGuard Home DNS sinkhole management & telemetry
│   │   ├── advanced_reboot/   # Dual-partition switching, power management & boot diagnostics
│   │   ├── bandwidth_monitor/ # Wired conntrack + nlbwmon traffic & speed limits summary
│   │   ├── charting/          # Real-time throughput charts & graph widgets
│   │   ├── core/              # Module contract & dynamic registry
│   │   ├── dhcp_dns/          # DHCP leases, static reservations & DNS settings
│   │   ├── diagnostics/       # Speed test, ping, traceroute, DNS lookup, routes & ARP
│   │   ├── domain_blocking/   # Domain-level blocking rules & per-profile overrides
│   │   ├── firewall_security/ # Firewall zones, rules, NAT & port forwarding
│   │   ├── json_export/       # Privacy-redacted JSON router configuration export
│   │   ├── log_viewer/        # System log (logread) & kernel buffer (dmesg) viewer
│   │   ├── network_diagnostic/# Gateway/WAN diagnostic checks
│   │   ├── package_manager/   # OPKG/APK dual-engine package management
│   │   ├── parental_controls/ # Device profiles, timed access & domain filtering
│   │   ├── services_system/   # Init scripts, cron scheduler & Dynamic DNS
│   │   ├── sqm/               # Smart Queue Management (SQM/QoS) bufferbloat control
│   │   ├── ssh_console/       # Interactive SSH shell & saved command library
│   │   ├── storage_monitoring/# Root/overlay flash & external USB storage tracking
│   │   ├── system_backup_upgrade/ # Config backup, sysupgrade & MTD partition tools
│   │   ├── system_monitoring/ # CPU, RAM, swap, uptime & hardware thermal sensors
│   │   ├── vpn_connectivity/  # WireGuard, OpenVPN, Tailscale, NextDNS & Cloudflare
│   │   └── wireless_management/ # Wireless radios, stations, QR share & MAC ACL
│   ├── screens/               # Core screens (Dashboard, Clients, Interfaces, Login, Settings, More)
│   ├── services/              # LuCI/ubus JSON-RPC client, LAN discovery, SSH & secure storage
│   ├── state/                 # Riverpod state controllers
│   ├── utils/                 # Security guardrails, HTTP client managers & platform utilities
│   ├── widgets/               # Shared UI widgets, gauges, preflight dialogs & charts
│   └── main.dart              # Application entry point & LicenseRegistry setup
├── scripts/                   # F-Droid changelog sync, AltStore/SideStore & release scripts
├── store-badges/              # Store and release download badges
├── test/                      # Unit, widget, and integration tests
├── altstore.json              # AltStore & SideStore compatible source manifest
├── pubspec.yaml               # Flutter package specification & dependencies
├── CHANGELOG.md               # Version history
├── CONTRIBUTING.md            # Contributor guidelines
├── LICENSE                    # GNU General Public License v3.0 (GPLv3)
├── PRIVACY_POLICY.md          # Privacy policy
└── README.md                  # Project documentation
```

</details>

---

## Router Requirements & Setup

Yala connects directly to your OpenWrt router over HTTP or HTTPS. To ensure full compatibility with all dashboard and monitoring features, install the standard LuCI and RPC modules on your router.

### OpenWrt 19.07 to 23.05 (OPKG)

```bash
opkg update
opkg install luci-mod-rpc rpcd-mod-luci rpcd-mod-iwinfo luci-mod-status
[ -x /etc/init.d/uhttpd ] && opkg install uhttpd-mod-ubus && /etc/init.d/uhttpd restart
/etc/init.d/rpcd restart
```

> [!NOTE]
> OpenWrt 19.07 and minimal custom builds may omit `uhttpd-mod-ubus`, which exposes the `/ubus` HTTP JSON-RPC endpoint that YALA uses (skip `uhttpd-mod-ubus` on `nginx`-based firmware). If `/ubus` is missing during login, YALA detects it automatically and offers a one-click SSH installer.

### OpenWrt 24.10, 25.x & Snapshots (APK)

```bash
apk update
apk add rpcd-mod-luci rpcd-mod-iwinfo luci-mod-status
/etc/init.d/rpcd restart
```

> [!TIP]
> If your router already has standard LuCI web interface installed, most of these modules (`rpcd-mod-luci`, `luci-mod-status`) are usually already present. Yala automatically detects the available endpoints on your router.

</details>

---

## Security & Privacy

- **No Telemetry or Analytics:** No tracking SDKs, crash telemetry, or ad identifiers are bundled in any edition (Google Play, GitHub Releases, F-Droid, or iOS Beta).
- **On-Device Credential Vault:** Router hosts, passwords, SSH credentials, and session tokens stay on your device inside Android KeyStore or Apple iOS Keychain.
- **Self-Device Guard:** Checks your device's active IP, MAC, and Wi-Fi interface before applying firewall or MAC filter rules so you don't lock yourself out.
- **Atomic UCI Rollback:** Runs `uci revert` automatically when a multi-step configuration update fails partway through.
- **HTTPS & Custom Ports:** Supports HTTPS, custom ports, and optional self-signed certificate trust for local subnets.

---

## Building & Running

<details>
<summary><b>Prerequisites, Quick Run & Release Package Instructions</b></summary>
<br>

### Prerequisites

- **Flutter SDK:** 3.47.x (matches [CI](.github/workflows/ci.yml))
- **Dart SDK:** bundled with Flutter
- **JDK:** OpenJDK 21 (CI) or 17+
- **Android Studio / Android SDK:** API 35+ for release builds

### Quick Local Run

```bash
# 1. Clone repository
git clone https://github.com/GiridharSalana/yala.git
cd yala

# 2. Install dependencies
flutter pub get

# 3. Check formatting and static analysis
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-warnings --no-fatal-infos

# 4. Run test suite
flutter test

# 5. Run application on connected device
flutter run
```

### Building release APKs (community flavor)

```bash
flutter build apk --split-per-abi --release \
  --flavor community \
  --dart-define=FLAVOR=community \
  --dart-define=OFFICIAL_BUILD=true
```

Outputs per-ABI APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`). CI also builds a universal APK and AAB on release tags.

---

## Continuous Integration & Releases

This is a **personal fork**: builds are for my own devices only. I install APKs from **[GitHub Releases](https://github.com/GiridharSalana/yala/releases)** — not published to Play Store, F-Droid, or any other store.

**GitHub Actions** on this repo:

| Workflow | Trigger | What it does |
|----------|---------|----------------|
| [**CI & Release**](.github/workflows/ci.yml) | PRs & pushes to `main` | Format, analyze, test |
| Same workflow | Push tag `v*` or manual dispatch | Build signed APKs/AAB and attach to [Releases](https://github.com/GiridharSalana/yala/releases) |

Pushes to `main` alone do **not** create a release — tag or run the workflow manually with a version (e.g. `v2.2.5+231`).

**Versioning:**

| Part | Rule |
|------|------|
| **`X.Y.Z`** | Match upstream’s **latest [GitHub release](https://github.com/nightcodex7/yala/releases)** (e.g. **2.2.5**), not unreleased bumps on `main`. |
| **`+N`** | This fork’s Android `versionCode` — **must increase** every APK you ship (e.g. last was `+230` → next `+231`). Independent of upstream’s `+225`. |

Example after syncing upstream **v2.2.5**: `version: 2.2.5+231` in `pubspec.yaml`.

**To create a release:**
1. Set `X.Y.Z` to upstream’s latest release; bump **`+N`** by 1, commit, push `main`.
2. **Tag push (recommended):** `git tag 'v2.2.5+231' && git push origin 'v2.2.5+231'` — tag must match `pubspec.yaml` (Release workflow listens for `v*`).
3. **Manual:** Actions → **CI & Release** → **Run workflow** → set **version** to the same tag (e.g. `v2.2.5+231`).

**GitHub Actions secrets** (repo → Settings → Secrets and variables → Actions):

| Secret | Value |
|--------|--------|
| `ANDROID_KEYSTORE_BASE64` | Base64 of `upload-keystore.jks` (repo root) |
| `ANDROID_KEY_PROPERTIES_BASE64` | Base64 of `android/key.properties` |

Use the same layout as [android/key.properties.example](android/key.properties.example): `storeFile=../upload-keystore.jks` so local builds and CI match.

```bash
# macOS — create or refresh secrets on your fork
gh secret set ANDROID_KEYSTORE_BASE64 -R GiridharSalana/yala < <(base64 -i upload-keystore.jks)
gh secret set ANDROID_KEY_PROPERTIES_BASE64 -R GiridharSalana/yala < <(base64 -i android/key.properties)
```

After a release finishes, download **`app-arm64-v8a-release.apk`** (most phones) or **`app-universal-release.apk`** from the release page.

</details>

---

## Contributing

This repository is a **personal fork**, not a second upstream. For changes to Yala features, please contribute to [nightcodex7/yala](https://github.com/nightcodex7/yala) (see their [CONTRIBUTING.md](https://github.com/nightcodex7/yala/blob/main/CONTRIBUTING.md)).

Fork-specific notes (syncing upstream, local builds) are in [CONTRIBUTING.md](CONTRIBUTING.md). Open an [issue](https://github.com/GiridharSalana/yala/issues) here only for problems with **this fork’s** builds, package ID, or CI.

---

## Disclaimer & Trademarks

> [!NOTE]
> **YALA is an independent, community-developed open-source project. It is not affiliated with, endorsed by, or sponsored by any of the following organizations or projects:**
>
> - **OpenWrt Project** — YALA communicates with OpenWrt-based routers via their published LuCI JSON-RPC and ubus APIs. "OpenWrt" is a registered trademark of the OpenWrt Project.
> - **AdGuard Ltd.** — The AdGuard Home module manages AdGuard Home instances via their published REST API. "AdGuard" and "AdGuard Home" are trademarks of AdGuard Ltd.
> - **WireGuard LLC** — YALA reads WireGuard interface status from the kernel. "WireGuard" is a registered trademark of Jason A. Donenfeld.
> - **Tailscale Inc.** — YALA reads Tailscale status output exposed through the router. "Tailscale" is a trademark of Tailscale Inc.
> - **Cloudflare, Inc.** — YALA reads `cloudflared` tunnel service status. "Cloudflare" is a trademark of Cloudflare, Inc.
> - **NextDNS Inc.** — YALA reads NextDNS integration status from the router. "NextDNS" is a trademark of NextDNS Inc.
> - **Apple Inc.** — iOS, iPadOS, iPhone, iPad are trademarks of Apple Inc.
> - **Google LLC** — Android, Google Play are trademarks of Google LLC.
>
> All product names, logos, brands, trademarks, and registered trademarks are the property of their respective owners and are used here for identification purposes only.

---

## Origin, Attribution & Licensing

> [!IMPORTANT]
> **Yala** is an independent, standalone project originally based on [`cogwheel0/luci-mobile`](https://github.com/cogwheel0/luci-mobile), created and authored by **cogwheel0**.
>
> Since diverging from the original codebase, Yala has been extensively refactored, modernized, and expanded by **@nightcodex7** with new capabilities including dual package managers (`apk` / `opkg`), a complete network diagnostics suite, tablet & foldable responsive layouts, hardware thermal monitoring, atomic rollbacks, and multi-language support.
>
> This fork (`GiridharSalana/yala`) is for **personal use only**: package ID `com.giridharsalana.yala`, builds via GitHub Actions, APKs installed from GitHub Releases. It adds minor UX improvements (auto-login on launch, wireless interface badge).
>
> The complete codebase — including original upstream code and all subsequent modifications — is licensed under the [GNU General Public License v3.0 (GPL-3.0-or-later)](LICENSE).
>
> Sincere thanks to:
> - **cogwheel0** — for creating the original foundation for mobile LuCI management
> - **@nightcodex7** — for extensive refactoring, modernization, and feature expansion

> [!NOTE]
> **Licensing Historical Correction:**  
> Early releases of this project were inadvertently published with an Apache-2.0 identifier. That has since been completely corrected. The project is strictly licensed under GPL-3.0-or-later in accordance with the original project's copyleft terms.

### Copyright

- Original work Copyright (C) 2025–2026 [cogwheel0](https://github.com/cogwheel0).
- Yala modifications Copyright (C) 2026 [@nightcodex7](https://github.com/nightcodex7).
- This fork Copyright (C) 2026 [GiridharSalana](https://github.com/GiridharSalana).

---

## Upstream sync

Track [nightcodex7/yala](https://github.com/nightcodex7/yala) and merge periodically:

```bash
git remote add upstream https://github.com/nightcodex7/yala.git   # once
git fetch upstream
git checkout main && git pull origin main
git merge upstream/main
```

After resolving conflicts, **keep fork identity**: `com.giridharsalana.yala`, [`lib/config/app_config.dart`](lib/config/app_config.dart) (repo URLs & maintainer), [`.github/workflows/ci.yml`](.github/workflows/ci.yml), and splash/login behavior. Set `pubspec.yaml` per the versioning table, run `dart analyze` and `flutter test`, push `main`, and tag `vX.Y.Z+N` to match.

**Quick links:** [Upstream repo](https://github.com/nightcodex7/yala) · [Upstream releases](https://github.com/nightcodex7/yala/releases) · [Privacy policy](PRIVACY_POLICY.md) · [License](LICENSE)