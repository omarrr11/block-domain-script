#!/bin/bash

echo "please, Enter the domain to block:"
read domain

ip=$(dig +short $domain | head -n 1)

if [ -z "$ip" ]; then
  echo "Could not resolve domain."
  exit 1
fi

iptables -A OUTPUT -d $ip -j DROP
echo "Blocked $ip ($domain) using iptables."

