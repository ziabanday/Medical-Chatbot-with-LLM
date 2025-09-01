#!/usr/bin/env bash
# =====================================================
# SehatAI Project Bootstrap Script
# Purpose: Create folders and starter files for MVP
# Tech stack: Python, FastAPI, LangChain, Pinecone, OpenAI
# =====================================================

# --- 1. Create main project directories ---
mkdir -p src                # Source code for chatbot logic
mkdir -p api                # FastAPI application files (routes, models)
mkdir -p rag/ingest         # Scripts for loading/cleaning/embedding medical data
mkdir -p rag/prompts        # Prompt templates for LLM
mkdir -p rag/retrieval      # Retriever logic (FAISS/Pinecone)
mkdir -p rag/eval           # Evaluation scripts + test queries
mkdir -p data/raw           # Raw GEM/MedlinePlus data
mkdir -p data/vectorstores  # Local FAISS index storage
mkdir -p research           # Jupyter notebooks for experiments
mkdir -p scripts            # Bash/utility scripts

# --- 2. Create core Python package files ---
touch src/__init__.py
touch src/helper.py          # Utility functions (env loader, text cleaners, logging)
touch src/prompt.py          # Centralized LLM prompt templates

# --- 3. Create FastAPI app entrypoint ---
touch api/__init__.py
touch api/main.py            # FastAPI app factory + routes include
touch api/config.py          # Reads settings from .env (API keys, Pinecone index)
touch api/deps.py            # Dependency injection (clients, retrievers, settings)
touch api/routes.py          # REST endpoints (e.g. /chat, /healthz)

# --- 4. Environment + dependencies ---
touch .env                   # Secrets (OpenAI & Pinecone keys) - DO NOT commit
touch .env.example           # Safe template (no keys) for sharing
touch requirements.txt       # Python packages list

# --- 5. Setup + top-level scripts ---
touch setup.py               # (optional) Legacy Python packaging file
touch scripts/run_api.sh     # Start FastAPI with uvicorn
touch scripts/ingest.sh      # Run data ingestion & embedding pipeline
touch scripts/eval.sh        # Run evaluation queries on the chatbot

# --- 6. Research notebook for quick experiments ---
touch research/trials.ipynb

# --- 7. Final message ---
echo "✅ SehatAI project structure created successfully!"
