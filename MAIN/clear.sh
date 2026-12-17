#!/bin/bash

set -e

# Удаление сертификата из хранилища Chromium (NSS)
if [ -f "$HOME/.pki/nssdb/cert9.db" ]; then
    certutil -D \
    -d sql:$HOME/.pki/nssdb \
    -n "Local Network CA" 2>/dev/null || true
fi

# Удаление сертификата из системного хранилища
sudo rm -f /usr/local/share/ca-certificates/local-network-ca.crt

# Обновление системного хранилища
sudo update-ca-certificates

echo "CA certificate successfully removed!"