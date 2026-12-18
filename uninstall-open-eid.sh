#!/bin/bash
# SPDX-FileCopyrightText: Estonian Information System Authority
# SPDX-License-Identifier: MIT-0

# This script removes open-eid .deb packages
set -e

sudo dpkg --purge \
  opensc opensc-pkcs11 awp \
  chrome-token-signing chrome-token-signing-policy firefox-pkcs11-loader \
  token-signing-native token-signing-chrome token-signing-firefox \
  web-eid web-eid-native web-eid-chrome web-eid-firefox \
  libdigidoc-common libdigidoc-tools libdigidoc2 \
  libdigidocpp-common libdigidocpp-tools libdigidocpp1 \
  qdigidoc4 qdigidoc qesteidutil qdigidoc-tera open-eid
sudo rm -f /etc/apt/sources.list.d/ria-repository.list
sudo rm -f /etc/apt/trusted.gpg.d/ria-repository.gpg
sudo rm -f /usr/share/keyrings/ria-repository.gpg
# Installations before 2021 added the keys to the global keyring with apt-key
if [ -f /etc/apt/trusted.gpg ]; then
  for fpr in 43650273CE9516880D7EB581B339B36D592073D4 16A4D8047F6FD921EE24D3F9E9AB214DC6C83D68; do
    sudo gpg --batch --yes --no-default-keyring --keyring /etc/apt/trusted.gpg --delete-keys "$fpr" 2>/dev/null || true
  done
fi
