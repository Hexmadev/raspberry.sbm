certutil -D -d sql:$HOME/.pki/nssdb -n "Local Network CA" 2>/dev/null || true

sudo rm -f /usr/local/share/ca-certificates/local-network-ca.crt

sudo update-ca-certificates