#!/bin/bash
# start-capture.sh
# Starts a tcpdump capture on the specified interface and saves to a timestamped pcap file
# Usage: sudo ./start-capture.sh [interface]
# Example: sudo ./start-capture.sh eth0

INTERFACE=${1:-eth0}
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUTPUT_FILE="capture_${TIMESTAMP}.pcap"

echo "[*] Starting tcpdump on interface: $INTERFACE"
echo "[*] Saving capture to: $OUTPUT_FILE"
echo "[*] Press Ctrl+C to stop"
echo ""

sudo tcpdump -i "$INTERFACE" -w "$OUTPUT_FILE" -v

echo ""
echo "[*] Capture saved to $OUTPUT_FILE"
echo "[*] Open with: wireshark $OUTPUT_FILE"
