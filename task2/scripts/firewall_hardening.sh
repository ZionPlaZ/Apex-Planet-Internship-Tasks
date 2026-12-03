#!/bin/bash
# ApexPlanet Task 2: Netfilter/iptables Baseline Hardening & Scan Throttling

# 1. Flush existing rules and delete custom chains
sudo iptables -F
sudo iptables -X

# 2. Set Default Policies (Drop all incoming by default - Zero Trust approach)
sudo iptables -P INPUT DROP
sudo iptables -P FORWARD DROP
sudo iptables -P OUTPUT ACCEPT

# 3. Allow Loopback (Localhost) communication
sudo iptables -A INPUT -i lo -j ACCEPT

# 4. Allow Established and Related connections (Stateful Inspection)
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 5. Whitelist Authorized Inbound Services (SSH & HTTP from private subnet)
sudo iptables -A INPUT -p tcp -s 192.168.56.0/24 --dport 22 -j ACCEPT
sudo iptables -A INPUT -p tcp -s 192.168.56.0/24 --dport 80 -j ACCEPT

# 6. Mitigate Rapid Port Scanning (Rate-limiting new SYN connections)
# If a single host opens more than 8 new connections within 30 seconds, drop subsequent packets
sudo iptables -A INPUT -p tcp --syn -m recent --set --name PORTSCAN
sudo iptables -A INPUT -p tcp --syn -m recent --update --seconds 30 --hitcount 8 --name PORTSCAN -j DROP

# 7. Log and Drop all other unmatched incoming traffic
sudo iptables -A INPUT -m limit --limit 5/min -j LOG --log-prefix "IPTABLES_DROPPED: " --log-level 7
sudo iptables -A INPUT -j DROP

# 8. List active rule set with line numbers
sudo iptables -L -n -v --line-numbers