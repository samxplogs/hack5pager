<p align="center">
  <img src="https://cdn.shopify.com/s/files/1/0068/2142/files/pager-transparent.png?v=1765835552" alt="WiFi Pineapple Pager" width="400">
</p>

<h1 align="center">Hak5 WiFi Pineapple Pager - Scripts & Experiments</h1>

<p align="center">
  A collection of scripts, tools, and experiments for the <a href="https://shop.hak5.org/products/wifi-pineapple-pager">WiFi Pineapple Pager</a> by Hak5.
</p>

<p align="center">
  <a href="https://www.youtube.com/@samxplogs">
    <img src="https://img.shields.io/badge/YouTube-@samxplogs-red?style=for-the-badge&logo=youtube" alt="YouTube">
  </a>
</p>

---

## Scripts

### `sync-pager-payloads.sh`

Automated payload sync tool that downloads all payloads from the [official Hak5 repository](https://github.com/hak5/wifipineapplepager-payloads) and installs them directly to your Pager via SSH.

**Features:**
- Dependency check (git, sshpass, scp)
- Interactive SSH credential prompt
- Connection test before transfer
- Transfers all payload categories (alerts, recon, user)
- Post-install verification summary

**Usage:**
```bash
chmod +x sync-pager-payloads.sh
./sync-pager-payloads.sh
```

### `demo-recording.sh`

A simulated version of the payload sync script designed for video recording and demos. Reproduces the full script output with typing effects and realistic delays — no actual device connection required.

**Usage:**
```bash
chmod +x demo-recording.sh
./demo-recording.sh
```

---

## Experiments

| # | Experiment | Description | Video |
|---|-----------|-------------|-------|
| 1 | Payload Sync | Bulk-syncing all official Hak5 payloads to the Pager over SSH | Coming soon |

More experiments coming soon — subscribe to stay updated.

---

## Requirements

- WiFi Pineapple Pager by Hak5
- `git`, `sshpass`, `scp` (OpenSSH)
- macOS / Linux

## Install dependencies

```bash
# macOS
brew install sshpass git

# Debian / Ubuntu
sudo apt install sshpass git openssh-client

# Arch
sudo pacman -S sshpass git openssh
```

---

## Disclaimer

These scripts and experiments are intended for **authorized security testing and educational purposes only**. Always ensure you have proper authorization before testing on any network. The author is not responsible for any misuse.

---

<p align="center">
  Made by <a href="https://www.youtube.com/@samxplogs">samxplogs</a>
</p>
