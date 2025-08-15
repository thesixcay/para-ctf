#!/bin/bash
# Script de reconocimiento rápido
TARGET=$1
if [ -z "$TARGET" ]; then
    echo "Uso: $0 <objetivo>"
    exit 1
fi

echo "[*] Escaneando puertos..."
nmap -sV -T4 $TARGET

echo "[*] Enumerando directorios..."
gobuster dir -u http://$TARGET -w /usr/share/wordlists/dirb/common.txt

echo "[*] Extrayendo metadatos..."
exiftool *.jpg 2>/dev/null
