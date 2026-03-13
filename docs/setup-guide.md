# Setup Guide

This guide walks through how to replicate the home SOC lab from scratch on a Kali Linux VM.

---

## Prerequisites

- Kali Linux (VM or bare metal)
- Internet access from the VM
- A network interface to monitor (use `ip a` to find yours — commonly `eth0` or `wlan0`)

---

## Step 1: Install Suricata

```bash
sudo apt update
sudo apt install suricata -y
```

Update the Emerging Threats ruleset:

```bash
sudo suricata-update
```

This pulls 49,000+ rules from the Emerging Threats Open feed into `/var/lib/suricata/rules/`.

---

## Step 2: Configure Suricata

Edit `/etc/suricata/suricata.yaml`:

- Set your home network range under `vars > address-groups > HOME_NET`
- Set your network interface under `af-packet` (match the output of `ip a`)
- Make sure `eve-log` is enabled so alerts output to `eve.json`

See `suricata/suricata.yaml` in this repo for a sanitized reference config.

Start Suricata:

```bash
sudo systemctl start suricata
sudo systemctl enable suricata
```

Verify it's running:

```bash
sudo systemctl status suricata
```

---

## Step 3: Start tcpdump Capture

Use the helper script to start capturing:

```bash
chmod +x scripts/start-capture.sh
sudo ./scripts/start-capture.sh
```

Or manually:

```bash
sudo tcpdump -i eth0 -w capture.pcap
```

Open the `.pcap` file in Wireshark for manual traffic analysis.

---

## Step 4: Install InfluxDB

```bash
sudo apt update && sudo apt install influxdb -y
sudo systemctl start influxdb
sudo systemctl enable influxdb
```

Create the database:

```bash
influx -execute "CREATE DATABASE suricata"
```

Verify it was created:

```bash
influx -execute "SHOW DATABASES"
```

You should see `suricata` in the list. No token or org needed for InfluxDB v1.

---

## Step 5: Install and Configure Telegraf

```bash
sudo apt install telegraf -y
```

Copy the config from this repo:

```bash
sudo cp telegraf/telegraf.conf /etc/telegraf/telegraf.conf
```

Start Telegraf:

```bash
sudo systemctl start telegraf
sudo systemctl enable telegraf
```

---

## Step 6: Set Up Grafana

```bash
sudo apt install grafana -y
sudo systemctl start grafana-server
sudo systemctl enable grafana-server
```

Access the Grafana UI at `http://localhost:3000` (default login: admin/admin).

Add InfluxDB as a data source:
- Go to Configuration > Data Sources > Add data source
- Select InfluxDB
- Set the URL to `http://localhost:8086`
- Enter your org, bucket, and token

Import the dashboard:
- Go to Dashboards > Import
- Upload `grafana/dashboard.json` from this repo

---

## Verifying Alerts

Check that Suricata is generating alerts:

```bash
sudo tail -f /var/log/suricata/eve.json | python3 -m json.tool
```

You should see JSON alert objects appearing as traffic hits rules. Common triggers on a home network include ARP and ICMP-related signatures.
