#!/bin/bash
echo "Removing orphaned packages..."
sudo pacman -Rns $(pacman -Qdtq) 2>/dev/null || echo "No orphans found"

echo "Cleaning package cache..."
sudo paccache -r

echo "Cleaning journal logs (keeping last 2 weeks)..."
sudo journalctl --vacuum-time=2weeks

echo "Cleaning user cache..."
rm -rf ~/.cache/* 2>/dev/null

echo "Done!"
