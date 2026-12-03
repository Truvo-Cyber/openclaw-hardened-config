#!/usr/bin/env bash
# macOS application firewall on the HOST: on, stealth mode, Lume blocked inbound.
# Needs sudo. Review before running. Verify afterwards from a second device on the same
# network: a VNC connection to the host's LAN address and the Lume VNC port should fail.
set -euo pipefail
FW=/usr/libexec/ApplicationFirewall/socketfilterfw
sudo $FW --setglobalstate on
sudo $FW --setstealthmode on
sudo $FW --add ~/.local/share/lume/lume.app
sudo $FW --blockapp ~/.local/share/lume/lume.app
