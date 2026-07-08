#!/bin/bash

set -euo pipefail

#############################################
# CortexLab Backup Framework v1
#############################################

HOMELAB_ROOT="/home/amshith/git/homelab"
BACKUP_ROOT="/mnt/storage/backups"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

echo "======================================="
echo " CortexLab Backup Framework"
echo " Backup Time : $DATE"
echo "======================================="

mkdir -p "$BACKUP_ROOT/daily"
mkdir -p "$BACKUP_ROOT/weekly"
mkdir -p "$BACKUP_ROOT/monthly"
mkdir -p "$BACKUP_ROOT/configs"
mkdir -p "$BACKUP_ROOT/compose"
mkdir -p "$BACKUP_ROOT/homepage"
mkdir -p "$BACKUP_ROOT/traefik"
mkdir -p "$BACKUP_ROOT/scripts"

#############################################
# Configurations
#############################################

echo "[1/6] Backing up configurations..."

tar -czf \
"$BACKUP_ROOT/configs/configs_$DATE.tar.gz" \
-C "$HOMELAB_ROOT" \
configs

#############################################
# Docker Compose
#############################################

echo "[2/6] Backing up compose files..."

tar -czf \
"$BACKUP_ROOT/compose/compose_$DATE.tar.gz" \
-C "$HOMELAB_ROOT" \
compose

#############################################
# Homepage
#############################################

echo "[3/6] Backing up Homepage..."

tar -czf \
"$BACKUP_ROOT/homepage/homepage_$DATE.tar.gz" \
-C "$HOMELAB_ROOT/configs" \
homepage

#############################################
# Traefik
#############################################

echo "[4/6] Backing up Traefik..."

tar -czf \
"$BACKUP_ROOT/traefik/traefik_$DATE.tar.gz" \
-C "$HOMELAB_ROOT/configs" \
traefik

#############################################
# Scripts
#############################################

echo "[5/6] Backing up scripts..."

tar -czf \
"$BACKUP_ROOT/scripts/scripts_$DATE.tar.gz" \
-C "$HOMELAB_ROOT" \
scripts

#############################################
# Git Metadata
#############################################

echo "[6/6] Saving Git revision..."

git -C "$HOMELAB_ROOT" rev-parse HEAD \
> "$BACKUP_ROOT/git_revision_$DATE.txt"

echo
echo "======================================="
echo " Backup Completed Successfully"
echo "======================================="
