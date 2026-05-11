#!/usr/bin/env bash
# generate-self-signed-cert.sh — Generate a self-signed TLS certificate
# Chapter 40: Encryption and TLS
set -euo pipefail

DOMAIN="${1:-localhost}"
DAYS="${2:-365}"
OUT_DIR="${3:-.}"

echo "=== Generating Self-Signed Certificate ==="
echo "Domain: $DOMAIN"
echo "Validity: $DAYS days"
echo ""

openssl req -x509 -newkey rsa:4096 \
    -keyout "$OUT_DIR/$DOMAIN.key" \
    -out "$OUT_DIR/$DOMAIN.crt" \
    -sha256 -days "$DAYS" -nodes \
    -subj "/C=US/ST=State/L=City/O=Organization/CN=$DOMAIN" \
    -addext "subjectAltName=DNS:$DOMAIN,DNS:*.$DOMAIN,IP:127.0.0.1"

echo "✓ Certificate: $OUT_DIR/$DOMAIN.crt"
echo "✓ Private Key: $OUT_DIR/$DOMAIN.key"
echo ""
echo "── Certificate Info ──"
openssl x509 -in "$OUT_DIR/$DOMAIN.crt" -noout -text | grep -E "Issuer|Subject|Not|DNS"
