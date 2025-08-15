#!/bin/bash
# Script para crackear hashes con John
HASHFILE=$1
if [ -z "$HASHFILE" ]; then
    echo "Uso: $0 <archivo_hashes>"
    exit 1
fi
john --wordlist=/usr/share/wordlists/rockyou.txt $HASHFILE
