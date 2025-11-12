#!/bin/bash
set -e

echo "Updating apt and installing ffmpeg..."
apt-get update -y
apt-get install -y ffmpeg

echo "Starting bot..."
python bot.py
