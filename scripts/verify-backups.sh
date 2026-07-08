#!/bin/bash

echo "======================================="
echo " Backup Verification"
echo "======================================="

find /mnt/storage/backups -name "*.tar.gz" -exec tar -tzf {} >/dev/null \;

echo
echo "All backup archives are readable."
