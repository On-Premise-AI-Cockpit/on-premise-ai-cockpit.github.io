@echo off
title llama-server Profil B (16 GB RAM + NVIDIA CUDA GPU)
rem Vorlage fuer NVIDIA-Grafikkarten (6-8 GB VRAM oder mehr) - siehe Kapitel 7.2 und 7.3.
rem WICHTIG (Windows CUDA-DLL-Regel):
rem Entpacken Sie zwingend BEIDE zusammengehoerigen ZIP-Archive DERSELBEN CUDA-Version in DENSELBEN Ordner:
rem   1) llama-<build>-bin-win-cuda-<version>-x64.zip   (llama-server.exe, ggml-cuda.dll)
rem   2) cudart-llama-bin-win-cuda-<version>-x64.zip    (cudart64_*.dll, cublas64_*.dll, cublasLt64_*.dll)
rem Fuer AMD- oder Intel-GPUs laden Sie stattdessen das Vulkan-Paket (bin-win-vulkan-x64.zip) ohne CUDA-DLLs.
rem --host 127.0.0.1: nur von diesem Rechner erreichbar.
rem --api-key-file schluessel.txt: schuetzt die Schnittstelle vor fremden Browser-Tabs.
rem --reasoning-budget 0: deaktiviert lange Denkpausen bei Denkmodellen (z. B. Qwen 3.5).
cd /d "%~dp0"

if not exist schluessel.txt (
  echo [FEHLER] Bitte zuerst die Datei schluessel.txt mit einem eigenen Schluessel neben dieser Startdatei anlegen.
  pause
  exit /b 1
)

if not exist cudart64_*.dll (
  echo [FEHLER] Keine cudart64_*.dll in diesem Ordner gefunden!
  echo.
  echo Fuer NVIDIA-CUDA unter Windows muessen BEIDE ZIP-Archive derselben CUDA-Version
  echo in denselben Ordner entpackt werden:
  echo   1. llama-...-bin-win-cuda-^<version^>-x64.zip
  echo   2. cudart-llama-bin-win-cuda-^<version^>-x64.zip
  echo.
  echo Ohne cudart64_*.dll / cublas64_*.dll bricht llama-server ab oder rechnet nur auf der CPU.
  echo (AMD/Intel-GPUs nutzen stattdessen bin-win-vulkan-x64.zip ohne CUDA-DLLs.)
  pause
  exit /b 1
)

if not exist cublas64_*.dll (
  echo [WARNUNG] Keine cublas64_*.dll in diesem Ordner gefunden - bitte pruefen Sie das cudart-ZIP-Archiv!
)

llama-server -m ./modelle/Qwen3.5-9B-Q4_K_M.gguf --host 127.0.0.1 --port 8080 --api-key-file schluessel.txt -ngl 99 -c 16384 -ctk q8_0 -ctv q8_0 -fa on --reasoning-budget 0
pause
