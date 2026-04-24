#!/bin/bash
set -e

apt-get install -y unattended-upgrades apt-listchanges

echo 'APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Unattended-Upgrade "1";
APT::Periodic::AutocleanInterval "7";
APT::Periodic::Remove-Unused-Dependencies "1";' > /etc/apt/apt.conf.d/20auto-upgrades

sed -i 's|//\s*"${distro_id}:${distro_codename}-updates";|"${distro_id}:${distro_codename}-updates";|' /etc/apt/apt.conf.d/50unattended-upgrades

echo "Unattended upgrades enabled and configured"
unattended-upgrades --dry-run --debug | tail -5
