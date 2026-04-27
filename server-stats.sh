#!/bin/bash

# Color codes
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly CYAN='\033[0;36m'
readonly NC='\033[0m'  # No Color

# Helper function to print section headers
print_header() {
    echo -e "${CYAN}================================================${NC}"
    echo -e "${YELLOW}$(printf "%*s\n" $(((${#1}+48)/2)) "$1")${NC}"
    echo -e "${CYAN}================================================${NC}"
}

# Helper function to print labeled information
print_info() {
    echo -e "${GREEN}${1}:${NC} ${2}"
}

# ============================================================
# System Information
# ============================================================
print_header "System Information"

os_info=$(grep "^PRETTY_NAME" /etc/os-release | cut -d'"' -f2)
print_info "OS" "$os_info"
print_info "System Uptime" "$(uptime -s)"
print_info "Load Average" "$(uptime | awk -F'load average:' '{print $2}')"

# ============================================================
# User Information
# ============================================================
print_header "User Details"

print_info "Logged in users" "$(who | awk '{printf "User: %s, Terminal: %s, Login: %s | ", $1, $2, $3}' | sed 's/ |$//')"
print_info "Failed login attempts" "$(lastb | head -10 | awk '{print $1}' | sort | uniq -c | tr '\n' ' ')"

# ============================================================
# Resource Usage
# ============================================================
print_header "Resource Details"

# CPU usage
cpu_usage=$(top -bn1 | grep "%Cpu(s)" | awk '{printf "%.1f", 100 - $8}')
print_info "Total CPU Usage" "${cpu_usage}%"

# Memory usage
read -r total_mem used_mem free_mem < <(free | awk 'NR==2 {print $2, $3, $4}')
mem_used_pct=$((used_mem * 100 / total_mem))
mem_free_pct=$((free_mem * 100 / total_mem))
print_info "Memory Usage" "Used: ${mem_used_pct}% | Free: ${mem_free_pct}%"

# Disk usage
disk_info=$(df -h | grep "/dev/root" | awk '{printf "Used: %s (%s) | Free: %s (%s)", $3, $5, $4, 100-substr($5,1,length($5)-1)"%"}')
print_info "Disk Usage" "$disk_info"

# Top 5 processes by CPU
print_info "Top 5 Processes by CPU" ""
ps aux --sort=-%cpu | head -6 | tail -5

echo

# Top 5 processes by Memory
print_info "Top 5 Processes by Memory" ""
ps aux --sort=-%mem | head -6 | tail -5