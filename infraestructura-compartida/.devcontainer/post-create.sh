#!/usr/bin/env bash
set -euo pipefail

echo "[bootstrap] Iniciando configuracion del entorno de desarrollo..."

if command -v apt-get >/dev/null 2>&1; then
  paquetes=()

  if ! command -v pg_isready >/dev/null 2>&1; then
    paquetes+=(postgresql-client)
  fi

  if ! command -v redis-cli >/dev/null 2>&1; then
    paquetes+=(redis-tools)
  fi

  if [ ${#paquetes[@]} -gt 0 ]; then
    echo "[bootstrap] Instalando paquetes del sistema: ${paquetes[*]}"
    sudo apt-get update
    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "${paquetes[@]}"
  fi
fi

if command -v dotnet >/dev/null 2>&1; then
  sudo mkdir -p /home/vscode/.nuget/NuGet /home/vscode/.dotnet/tools
  sudo chown -R vscode:vscode /home/vscode/.nuget /home/vscode/.dotnet

  export PATH="$PATH:/home/vscode/.dotnet/tools"
  if [ ! -x /home/vscode/.dotnet/tools/dotnet-ef ]; then
    echo "[bootstrap] Instalando dotnet-ef global"
    dotnet tool install --global dotnet-ef || dotnet tool update --global dotnet-ef
  fi

  if [ -x /home/vscode/.dotnet/tools/dotnet-ef ]; then
    sudo ln -sf /home/vscode/.dotnet/tools/dotnet-ef /usr/local/bin/dotnet-ef
  fi
fi

echo "[bootstrap] Entorno listo."
