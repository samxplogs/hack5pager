#!/bin/bash

# ============================================================================
# WiFi Pineapple Pager - Demo Recording Script
# Simulates script execution with delays for video recording
# ============================================================================
#
# Author: samxplogs
# YouTube: https://www.youtube.com/@samxplogs
#
# Description:
#   Demo version of the payload sync script for video recording.
#   Uses typing effects and delays for better readability.
#
# ============================================================================

# Terminal colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# Simulate typing effect for text output
type_text() {
    text="$1"
    for ((i=0; i<${#text}; i++)); do
        printf '%s' "${text:$i:1}"
        sleep 0.03
    done
}

# Simulate user typing input
fake_input() {
    sleep 0.5
    type_text "$1"
    sleep 0.3
    echo ""
}

# Clear screen and start demo
clear
sleep 1

# Show banner
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║       WiFi Pineapple Pager - Payload Sync Tool            ║"
echo "║                                                           ║"
echo "║  Syncs all payloads from the official Hak5 repository     ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo -e "${NC}"
sleep 2

# Simulate dependency check
echo -e "${BLUE}[*] Checking dependencies...${NC}"
sleep 1
echo -e "${GREEN}[+] All dependencies found.${NC}"
sleep 1

echo ""
echo -e "${BLUE}[*] Enter Pager connection details:${NC}"
echo ""
sleep 0.5

# Simulate username input
printf "    Username [root]: "
fake_input "root"

# Simulate password input (hidden)
printf "    Password: "
sleep 0.5
echo "••••••••"
sleep 0.5

# Simulate IP address input
printf "    IP Address [172.16.52.1]: "
fake_input "192.168.1.123"

echo ""
sleep 1

# Simulate SSH connection test
echo -e "${BLUE}[*] Testing SSH connection to root@192.168.1.123...${NC}"
sleep 1.5
echo -e "${GREEN}[+] Connection successful!${NC}"
sleep 1

# Simulate repository cloning
echo -e "${BLUE}[*] Cloning payload repository...${NC}"
sleep 2
echo -e "${GREEN}[+] Repository cloned successfully.${NC}"
sleep 1

# Simulate payload transfer
echo -e "${BLUE}[*] Transferring payloads to Pager...${NC}"
echo ""
sleep 0.5

echo -e "    ${YELLOW}[alerts]${NC} Transferring..."
sleep 1
echo -e "    ${GREEN}[alerts]${NC} Transferred ${BOLD}4${NC} payload(s)"
sleep 0.5

echo -e "    ${YELLOW}[recon]${NC} Transferring..."
sleep 1
echo -e "    ${GREEN}[recon]${NC} Transferred ${BOLD}2${NC} payload(s)"
sleep 0.5

echo -e "    ${YELLOW}[user]${NC} Transferring..."
sleep 1.5
echo -e "    ${GREEN}[user]${NC} Transferred ${BOLD}12${NC} payload(s)"
sleep 1

echo ""

# Show installed payloads summary
echo -e "${BLUE}[*] Verifying installation...${NC}"
echo ""
sleep 1

echo -e "${CYAN}=== Installed Payloads ===${NC}"
echo ""
sleep 0.5

echo "ALERTS:"
sleep 0.3
echo "  - deauth_flood_detected"
sleep 0.2
echo "  - handshake_captured"
sleep 0.2
echo "  - pineapple_auth_captured"
sleep 0.2
echo "  - pineapple_client_connected"
sleep 0.5

echo ""
echo "RECON:"
sleep 0.3
echo "  - access_point"
sleep 0.2
echo "  - client"
sleep 0.5

echo ""
echo "USER:"
sleep 0.3
for payload in "evil_portal" "exfiltration" "games" "general" "interception" "reconnaissance" "remote_access"; do
    echo "  - $payload"
    sleep 0.15
done
sleep 1

# Simulate cleanup
echo ""
echo -e "${BLUE}[*] Cleaning up temporary files...${NC}"
sleep 0.5
echo -e "${GREEN}[+] Done.${NC}"
sleep 1

# Show success message
echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║          Payload sync completed successfully!             ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""

sleep 3
