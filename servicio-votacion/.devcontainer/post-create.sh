#!/usr/bin/env bash
set -euo pipefail

echo "[bootstrap] Iniciando configuracion del entorno de desarrollo..."

instalar_herramientas_sistema() {
  if ! command -v apt-get >/dev/null 2>&1; then
    return
  fi

  local paquetes=()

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
}

preparar_dotnet() {
  if ! command -v dotnet >/dev/null 2>&1; then
    return
  fi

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

  local objetivo
  objetivo="$(find . \( -name "*.sln" -o -name "*.csproj" \) | head -n 1 || true)"
  if [ -n "$objetivo" ]; then
    echo "[bootstrap] Ejecutando dotnet restore"
    dotnet restore "$objetivo" || dotnet restore
  fi
}

preparar_maven() {
  if ! command -v mvn >/dev/null 2>&1; then
    return
  fi

  if find . -name pom.xml -print -quit | grep -q .; then
    echo "[bootstrap] Descargando dependencias Maven"
    mvn -q -DskipTests dependency:go-offline || true
  fi
}

preparar_node() {
  if ! command -v npm >/dev/null 2>&1; then
    return
  fi

  while IFS= read -r pkg; do
    local dir
    dir="$(dirname "$pkg")"
    echo "[bootstrap] Instalando dependencias Node en $dir"
    if [ -f "$dir/package-lock.json" ]; then
      (cd "$dir" && npm ci)
    else
      (cd "$dir" && npm install)
    fi
  done < <(find . -name package.json -not -path "*/node_modules/*")
}

instalar_herramientas_sistema
preparar_dotnet
preparar_maven
preparar_node

echo "[bootstrap] Entorno listo."
