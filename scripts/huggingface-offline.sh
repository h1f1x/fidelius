#!/usr/bin/env bash
# Laya lädt sein Modell nur beim ersten Start von Hugging Face, danach startet es offline.
set -euo pipefail

if [ -n "${HF_HUB_OFFLINE:-}" ]; then
  echo "HF_HUB_OFFLINE=$HF_HUB_OFFLINE"
  exit 0
fi
project=$(docker compose config 2>/dev/null | sed -n 's/^name: //p')
model_volume=$(docker volume ls -q --filter "label=com.docker.compose.project=$project" \
  --filter label=com.docker.compose.volume=laya-model-cache)
if [ -n "$model_volume" ]; then echo HF_HUB_OFFLINE=1; else echo HF_HUB_OFFLINE=0; fi
