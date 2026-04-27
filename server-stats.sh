#!/bin/bash
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color


echo -e "${CYAN}================================================${NC}"
echo -e "${YELLOW}                CPU Details                    ${NC}"
echo -e "${CYAN}================================================${NC}"

echo -e "${GREEN}System Information:${NC}"
echo -e "OS Information:" $(cat /etc/os-release | grep "PRETTY_NAME")
echo -e "System Uptime:" $(uptime -s)
echo -e "Load Average:" $(uptime | awk -F"load average:" '{print $2}')  

echo -e "${CYAN}================================================${NC}"
echo -e "${YELLOW}                User Details                    ${NC}"
echo -e "${CYAN}================================================${NC}"

echo -e "${GREEN}User Information:${NC}"
#Logged in users
echo -e "Logged in users:" $(who | awk '{print "User:" $1 " Terminal: " $2 " Login Time:" $3}'
echo -e "Failed login attempts:" $(lastb | head -10)

# Total CPU usage
echo -e "${CYAN}================================================${NC}"  
echo -e "${YELLOW}                Resource Details                    ${NC}"
echo -e "${CYAN}================================================${NC}"

echo -e "${GREEN}2. Total CPU usage: ${NC}"
top -bn1 | grep "%Cpu(s)" | awk '{print "Total CPU usage :" 100- $8 "% "}'
# Total memory usage (Free vs Used including percentage)
echo -e "${GREEN}3. Total Memory usage: ${NC}"
free | awk 'NR== 2 {print "Free Memory: " $4 " Free Percentage: "$4/$2*100"% " " Used Memory: " $3
" Used Percentage: " $3/$2*100 "% "}'
echo -e "${GREEN}4. Total Disk usage: ${NC}"
# Total disk usage (Free vs Used including percentage)
 df -h | grep "/dev/root" | awk '{print "Used: " $3 " Used Percentage: " $5 " Free:" $4 " Free Percentage:" 100-$5 "%"}'
# Top 5 processes by CPU usage
echo -e "${GREEN}5. Top 5 processes by CPU usage: ${NC}"
ps aux --sort=-%cpu | awk 'NR <=6'
# Top 5 processes by memory usage
echo -e "${GREEN}6. Top 5 processes by Memory usage: ${NC}"
ps aux --sort=-%mem | awk 'NR <=6'