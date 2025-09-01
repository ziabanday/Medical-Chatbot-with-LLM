#!/usr/bin/env bash
# ==========================================
# Trainer's Minimal Project Bootstrap Script
# Creates only the basic folders and files
# ==========================================

# --- 1. Create directories ---
mkdir -p src
mkdir -p research

# --- 2. Create source files ---
touch src/__init__.py
touch src/helper.py
touch src/prompt.py

# --- 3. Environment + setup ---
touch .env            # For API keys (OpenAI, Pinecone, etc.)
touch setup.py        # Python packaging/setup file
touch app.py          # Main application entrypoint

# --- 4. Research + dependencies ---
touch research/trials.ipynb
touch requirements.txt

# --- 5. Final message ---
echo "✅ Minimal project structure created successfully!"
