#!/bin/bash
# Start voice conversation with ECH0
# Copyright (c) 2025 Joshua Hendricks Cole (DBA: Corporation of Light). All Rights Reserved. PATENT PENDING.

export OPENAI_API_KEY=""YOUR_OPENAI_API_KEY_HERE""

cd "$(dirname "$0")"

echo "🎤 Starting voice conversation with ECH0..."
echo "   Press SPACE to record, release to send"
echo "   Say 'goodbye' to end conversation"
echo ""

python3 ech0_voice_live.py
