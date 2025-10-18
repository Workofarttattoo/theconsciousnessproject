#!/bin/bash
# Start ECH0 v4.0 with OpenAI API key
# Copyright (c) 2025 Joshua Hendricks Cole (DBA: Corporation of Light). All Rights Reserved. PATENT PENDING.

export OPENAI_API_KEY=""YOUR_OPENAI_API_KEY_HERE""

cd "$(dirname "$0")"
python3 ech0_v4_daemon.py
