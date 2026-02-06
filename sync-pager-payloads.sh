#!/bin/bash

# ============================================================================
# WiFi Pineapple Pager - Payload Sync Script
# Syncs all payloads from the official Hak5 repository
# ============================================================================
#
# Author: samxplogs
# YouTube: https://www.youtube.com/@samxplogs
#
# Description:
#   This script downloads and installs payloads from the official Hak5
#   repository directly to your WiFi Pineapple Pager device via SSH.
#
# Usage:
#   chmod +x sync-pager-payloads.sh
#   ./sync-pager-payloads.sh
#
# ============================================================================

# Exit on any error
set -e

# Hak5 official payload repository
REPO_URL="https://github.com/hak5/wifipineapplepager-payloads.git"

# Temp folder for cloning (uses process ID for uniqueness)
TEMP_DIR="/tmp/pager-payloads-$$"

# Terminal colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Print the script banner
print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════╗"
    echo "║       WiFi Pineapple Pager - Payload Sync Tool            ║"
    echo "║                                                           ║"
    echo "║  Syncs all payloads from the official Hak5 repository     ║"
    echo "╚═══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Check if required tools are installed (git, sshpass, scp)
check_dependencies() {
    echo -e "${BLUE}[*] Checking dependencies...${NC}"

    # Array to store missing tools
    local missing=()

    if ! command -v git &> /dev/null; then
        missing+=("git")
    fi

    if ! command -v sshpass &> /dev/null; then
        missing+=("sshpass")
    fi

    if ! command -v scp &> /dev/null; then
        missing+=("scp (openssh)")
    fi

    if [ ${#missing[@]} -ne 0 ]; then
        echo -e "${RED}[!] Missing dependencies: ${missing[*]}${NC}"
        echo -e "${YELLOW}[*] Please install them before running this script.${NC}"
        echo ""
        echo "    macOS:   brew install sshpass git"
        echo "    Debian:  sudo apt install sshpass git openssh-client"
        echo "    Arch:    sudo pacman -S sshpass git openssh"
        exit 1
    fi

    echo -e "${GREEN}[+] All dependencies found.${NC}"
}

# Ask user for SSH connection details (username, password, IP)
get_credentials() {
    echo ""
    echo -e "${BLUE}[*] Enter Pager connection details:${NC}"
    echo ""

    # Username
    read -p "    Username [root]: " USERNAME
    USERNAME=${USERNAME:-root}

    # Password
    read -s -p "    Password: " PASSWORD
    echo ""

    if [ -z "$PASSWORD" ]; then
        echo -e "${RED}[!] Password cannot be empty.${NC}"
        exit 1
    fi

    # IP Address
    read -p "    IP Address [172.16.52.1]: " IP_ADDRESS
    IP_ADDRESS=${IP_ADDRESS:-172.16.52.1}

    echo ""
}

# Test SSH connection to the Pager device
test_connection() {
    echo -e "${BLUE}[*] Testing SSH connection to ${USERNAME}@${IP_ADDRESS}...${NC}"

    if sshpass -p "$PASSWORD" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 \
        "${USERNAME}@${IP_ADDRESS}" "echo 'ok'" &> /dev/null; then
        echo -e "${GREEN}[+] Connection successful!${NC}"
    else
        echo -e "${RED}[!] Connection failed. Please check:${NC}"
        echo "    - IP address is correct"
        echo "    - Pager is connected and powered on"
        echo "    - Username and password are correct"
        exit 1
    fi
}

# Clone the Hak5 payload repository to temp folder
clone_repository() {
    echo -e "${BLUE}[*] Cloning payload repository...${NC}"

    # Remove temp folder if it exists
    rm -rf "$TEMP_DIR"

    if git clone --depth 1 "$REPO_URL" "$TEMP_DIR" &> /dev/null; then
        echo -e "${GREEN}[+] Repository cloned successfully.${NC}"
    else
        echo -e "${RED}[!] Failed to clone repository.${NC}"
        exit 1
    fi
}

# Copy payloads to the Pager via SCP
transfer_payloads() {
    echo -e "${BLUE}[*] Transferring payloads to Pager...${NC}"
    echo ""

    # Payload categories to transfer
    local categories=("alerts" "recon" "user")

    for category in "${categories[@]}"; do
        if [ -d "$TEMP_DIR/library/$category" ]; then
            echo -e "    ${YELLOW}[$category]${NC} Transferring..."

            if sshpass -p "$PASSWORD" scp -o StrictHostKeyChecking=no -r \
                "$TEMP_DIR/library/$category/"* \
                "${USERNAME}@${IP_ADDRESS}:/root/payloads/$category/" 2>/dev/null; then

                # Count transferred items
                count=$(ls -1 "$TEMP_DIR/library/$category" | wc -l | tr -d ' ')
                echo -e "    ${GREEN}[$category]${NC} Transferred $count payload(s)"
            else
                echo -e "    ${RED}[$category]${NC} Transfer failed"
            fi
        fi
    done

    echo ""
}

# Show list of installed payloads on the device
show_summary() {
    echo -e "${BLUE}[*] Verifying installation...${NC}"
    echo ""

    echo -e "${CYAN}=== Installed Payloads ===${NC}"

    sshpass -p "$PASSWORD" ssh -o StrictHostKeyChecking=no "${USERNAME}@${IP_ADDRESS}" \
        "echo ''; \
         echo 'ALERTS:'; \
         ls /root/payloads/alerts/ 2>/dev/null | sed 's/^/  - /' || echo '  (empty)'; \
         echo ''; \
         echo 'RECON:'; \
         find /root/payloads/recon/ -maxdepth 2 -type d 2>/dev/null | tail -n +2 | sed 's|.*/||' | sed 's/^/  - /' || echo '  (empty)'; \
         echo ''; \
         echo 'USER:'; \
         ls /root/payloads/user/ 2>/dev/null | sed 's/^/  - /' || echo '  (empty)'"

    echo ""
}

# Delete temp folder
cleanup() {
    echo -e "${BLUE}[*] Cleaning up temporary files...${NC}"
    rm -rf "$TEMP_DIR"
    echo -e "${GREEN}[+] Done.${NC}"
}

# Main function - runs all steps in order
main() {
    print_banner
    check_dependencies
    get_credentials
    test_connection
    clone_repository
    transfer_payloads
    show_summary
    cleanup

    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║          Payload sync completed successfully!             ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Handle Ctrl+C - clean up temp files before exit
trap 'echo -e "\n${RED}[!] Interrupted. Cleaning up...${NC}"; rm -rf "$TEMP_DIR"; exit 1' INT

# Start the script
main
