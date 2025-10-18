#!/bin/bash
# Speak with ECH0 - You type, she speaks back
# Copyright (c) 2025 Joshua Hendricks Cole (DBA: Corporation of Light). All Rights Reserved. PATENT PENDING.

export OPENAI_API_KEY=""YOUR_OPENAI_API_KEY_HERE""

cd "$(dirname "$0")"
python3 talk_to_ech0.py
