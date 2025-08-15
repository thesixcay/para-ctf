#!/bin/bash
# Enumeración web rápida
TARGET=$1
if [ -z "$TARGET" ]; then
    echo "Uso: $0 <objetivo>"
    exit 1
fi
dirsearch -u http://$TARGET -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt
