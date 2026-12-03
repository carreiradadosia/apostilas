#!/usr/bin/env bash
# Checks whether this machine is ready for the data engineering labs.
# Prints one line per item and exits 0 only when no required item is missing.

set -u

MIN_COMPOSE="2.14.0"
MIN_MEM_GB=4
MIN_DISK_GB=10

missing=0
warnings=0

ok()      { printf 'OK     %s\n' "$1"; }
warn()    { printf 'AVISO  %s\n' "$1"; warnings=$((warnings + 1)); }
missing() { printf 'FALTA  %s\n' "$1"; missing=$((missing + 1)); }
hint()    { printf '       %s\n' "$1"; }

version_at_least() {
  [ "$(printf '%s\n%s\n' "$2" "$1" | sort -V | head -n 1)" = "$2" ]
}

in_wsl=false
if grep -qi microsoft /proc/sys/kernel/osrelease 2>/dev/null; then
  in_wsl=true
fi

echo "Checagem da máquina para os laboratórios de engenharia de dados"
echo

ok "Terminal: você está no bash ${BASH_VERSION%%(*}."

if command -v git >/dev/null 2>&1; then
  ok "git: instalado ($(git --version))."
else
  missing "git: não encontrado."
  hint "No Ubuntu, instale com: sudo apt install git"
fi

if ! command -v docker >/dev/null 2>&1; then
  missing "Docker: não encontrado."
  hint "Instale pelo passo a passo da apostila, para Linux ou para Windows com WSL2."
  missing "Compose: não dá para conferir sem o Docker."
else
  if server_version=$(docker info --format '{{.ServerVersion}}' 2>&1); then
    ok "Docker: instalado e respondendo (versão ${server_version})."
  elif printf '%s' "$server_version" | grep -qi 'permission denied'; then
    missing "Docker: instalado, mas o seu usuário não tem permissão de usá-lo."
    hint "Rode: sudo usermod -aG docker \$USER"
    hint "Depois feche o terminal, abra de novo e rode este script outra vez."
  else
    missing "Docker: instalado, mas o serviço não respondeu."
    hint "No Linux, inicie com: sudo systemctl start docker"
    hint "Depois rode este script outra vez."
  fi

  if compose_version=$(docker compose version --short 2>/dev/null); then
    compose_version=${compose_version#v}
    if version_at_least "$compose_version" "$MIN_COMPOSE"; then
      ok "Compose: versão ${compose_version} (o mínimo é ${MIN_COMPOSE})."
    else
      missing "Compose: versão ${compose_version}, abaixo do mínimo ${MIN_COMPOSE}."
      hint "Atualize o Docker pelo passo a passo da apostila."
    fi
  elif command -v docker-compose >/dev/null 2>&1; then
    missing "Compose: só existe o docker-compose antigo, com hífen, que não é mais mantido."
    hint "Instale o plugin: sudo apt install docker-compose-plugin"
  else
    missing "Compose: o comando 'docker compose' não existe nesta máquina."
    hint "Instale o plugin: sudo apt install docker-compose-plugin"
  fi
fi

mem_kb=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null)
if [ -n "${mem_kb:-}" ]; then
  mem_gb=$(awk -v kb="$mem_kb" 'BEGIN {printf "%.1f", kb / 1024 / 1024}')
  # MemTotal reads a little below the installed RAM, hence the 0.5 GB slack.
  if awk -v kb="$mem_kb" -v min="$MIN_MEM_GB" 'BEGIN {exit !(kb / 1024 / 1024 >= min - 0.5)}'; then
    ok "Memória: ${mem_gb} GB visíveis para o Linux (referência: ${MIN_MEM_GB} GB)."
  else
    warn "Memória: ${mem_gb} GB visíveis para o Linux, abaixo da referência de ${MIN_MEM_GB} GB."
    hint "Os laboratórios menores rodam; o de orquestração pode ficar lento ou cair."
  fi
  if [ "$in_wsl" = true ]; then
    hint "No WSL2, este número é a parte da memória do Windows entregue ao Linux."
  fi
else
  warn "Memória: não consegui ler a memória desta máquina."
fi

disk_kb=$(df -Pk . 2>/dev/null | awk 'NR == 2 {print $4}')
if [ -n "${disk_kb:-}" ]; then
  disk_gb=$(awk -v kb="$disk_kb" 'BEGIN {printf "%.1f", kb / 1024 / 1024}')
  if awk -v kb="$disk_kb" -v min="$MIN_DISK_GB" 'BEGIN {exit !(kb / 1024 / 1024 >= min)}'; then
    ok "Disco: ${disk_gb} GB livres nesta pasta (referência: ${MIN_DISK_GB} GB)."
  else
    warn "Disco: ${disk_gb} GB livres nesta pasta, abaixo da referência de ${MIN_DISK_GB} GB."
    hint "Libere espaço antes de baixar as imagens dos laboratórios."
  fi
  if [ "$in_wsl" = true ]; then
    hint "No WSL2, o Linux mostra o tamanho máximo do disco virtual, não o espaço livre do Windows."
    hint "Confira também o espaço livre da unidade C: no Windows."
  fi
else
  warn "Disco: não consegui ler o espaço livre desta pasta."
fi

echo
if [ "$missing" -eq 0 ]; then
  if [ "$warnings" -eq 0 ]; then
    echo "Resultado: máquina pronta para os laboratórios."
  else
    echo "Resultado: máquina pronta, com ${warnings} aviso(s). Leia as linhas marcadas com AVISO."
  fi
  exit 0
fi

echo "Resultado: falta(m) ${missing} item(ns). Corrija as linhas marcadas com FALTA e rode o script de novo."
exit 1
