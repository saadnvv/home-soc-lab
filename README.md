# Home Network Security Monitoring Lab

A personal SOC (Security Operations Center) lab built on Kali Linux to capture, analyze, and visualize live home network traffic using open-source security tools.

---

## Overview

This project simulates a lightweight home SOC environment. The goal was to get hands-on experience with real network traffic analysis, IDS rule tuning, and log pipeline engineering — the kind of work that shows up in security analyst and network security roles.

The lab runs entirely inside a Kali Linux VM and monitors traffic from the host machine's network interface.

---

## Architecture

```
Network Interface (eth0/wlan0)
        |
        v
  tcpdump (raw capture)
        |
        v
  Suricata IDS (49,000+ Emerging Threats rules)
        |
        v
  eve.json (structured alert log)
        |
        v
  Telegraf (log ingestion agent)
        |
        v
  InfluxDB (time-series storage)
        |
        v
  Grafana (dashboard & visualization)
```

---

## Tools Used

| Tool | Purpose |
|------|---------|
| Kali Linux (VM) | Base operating system |
| Suricata | Intrusion Detection System (IDS) |
| tcpdump | Raw packet capture |
| Telegraf | Log ingestion and forwarding |
| InfluxDB | Time-series database for event storage |
| Grafana | Dashboard for alert visualization |

---

## What I Built

### Suricata IDS
- Deployed Suricata with the full **Emerging Threats Open ruleset** (49,000+ rules)
- Configured to monitor the VM's active network interface in IDS mode
- Outputs structured JSON alerts to `eve.json` for downstream ingestion

### tcpdump Capture
- Used tcpdump alongside Suricata to capture raw `.pcap` files for manual inspection in Wireshark
- Identified traffic patterns including **ARP broadcasts**, **ICMP echo requests/replies**, and other common protocols

### Log Pipeline (Telegraf → InfluxDB)
- Configured Telegraf to tail Suricata's `eve.json` output and forward events to InfluxDB
- InfluxDB stores all alert records as time-series data, enabling historical queries and trend analysis

### Grafana Dashboard
- Built a dashboard displaying:
  - IDS alert count over time
  - Top source IPs triggering alerts
  - Alert severity breakdown
  - Protocol distribution

---

## Traffic Observed

Running this lab against real home network traffic surfaced the following:

- **ARP activity** — constant ARP broadcasts from devices on the local subnet doing address resolution
- **ICMP** — echo requests and replies from devices pinging across the network
- **Suricata alerts firing** — rules triggered by normal but flagged traffic, giving insight into how IDS tuning and false positive management works in practice

---

## Key Takeaways

- Gained hands-on experience with the full pipeline from raw packet capture to structured alerting to dashboard visualization
- Understood how Suricata processes traffic and matches against signatures in real time
- Learned how false positives work in practice — many alerts on a home network are benign but still get flagged, which highlighted the importance of rule tuning
- Got comfortable reading and parsing `eve.json` structured logs, which is the same format used in enterprise Suricata deployments

---

## Repo Structure

```
home-soc-lab/
├── README.md
├── suricata/
│   └── suricata.yaml          # Suricata configuration (sanitized)
├── telegraf/
│   └── telegraf.conf          # Telegraf input/output config
├── grafana/
│   └── dashboard.json         # Grafana dashboard export
├── scripts/
│   └── start-capture.sh       # Helper script to start tcpdump capture
└── docs/
    └── setup-guide.md         # Full setup walkthrough
```

---

## Setup Guide

See [docs/setup-guide.md](docs/setup-guide.md) for a full step-by-step walkthrough of how to replicate this lab.

---

## Notes

- All captures were performed on a personal home network that I own and operate
- No packet data or raw captures are included in this repo
- IP addresses and MAC addresses have been removed from all config files

## Author

Saad Nav | [LinkedIn](https://linkedin.com/in/saadnav) | [GitHub](https://github.com/saadnav38)
