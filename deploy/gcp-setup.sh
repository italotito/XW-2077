#!/usr/bin/env bash
# ==============================================================================
# XW-2077 Bot • Setup Automatizado para Google Cloud Compute Engine (Ubuntu/Debian)
# ==============================================================================
# Uso:
#   chmod +x deploy/gcp-setup.sh
#   ./deploy/gcp-setup.sh
# ==============================================================================

set -euo pipefail

echo "⚡ Iniciando provisionamento da VM para o XW-2077 Bot..."

# 1. Configura 2 GB de Swap (essencial para estabilidade em VMs e2-micro de 1 GB RAM)
if ! swapon --show | grep -q "/swapfile"; then
    echo "💾 Criando arquivo de swap de 2 GB..."
    sudo fallocate -l 2G /swapfile || sudo dd if=/dev/zero of=/swapfile bs=1M count=2048 status=progress
    sudo chmod 600 /swapfile
    sudo mkswap /swapfile
    sudo swapon /swapfile
    if ! grep -q "^/swapfile " /etc/fstab; then
        echo "/swapfile none swap sw 0 0" | sudo tee -a /etc/fstab >/dev/null
    fi
    sudo sysctl vm.swappiness=10
    if ! grep -q "^vm.swappiness=" /etc/sysctl.conf; then
        echo "vm.swappiness=10" | sudo tee -a /etc/sysctl.conf >/dev/null
    fi
    echo "✅ Swap de 2 GB ativado!"
else
    echo "✅ Swap já configurado."
fi

# 2. Instala Docker + Docker Compose Plugin (caso não esteja instalado)
if ! command -v docker >/dev/null 2>&1; then
    echo "🐳 Instalando Docker Engine e Docker Compose Plugin..."
    sudo apt-get update
    sudo apt-get install -y ca-certificates curl gnupg
    sudo install -m 0755 -d /etc/apt/keyrings

    # Detecta distro (ubuntu ou debian)
    . /etc/os-release
    DISTRO_ID="${ID}"
    CODENAME="${VERSION_CODENAME}"

    curl -fsSL "https://download.docker.com/linux/${DISTRO_ID}/gpg" | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    sudo chmod a+r /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/${DISTRO_ID} \
      ${CODENAME} stable" | sudo tee /etc/apt/sources.list.d/docker.list >/dev/null

    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    sudo systemctl enable --now docker
    echo "✅ Docker instalado com sucesso!"
else
    echo "✅ Docker já instalado: $(docker --version)"
fi

# 3. Adiciona usuário atual ao grupo docker
if ! groups "$USER" | grep -q "\bdocker\b"; then
    echo "👤 Adicionando $USER ao grupo docker..."
    sudo usermod -aG docker "$USER"
    NEED_RELOGIN=true
else
    NEED_RELOGIN=false
fi

# 4. Prepara pasta data/ e arquivo .env na raiz do projeto
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

mkdir -p data
chmod 775 data

if [ ! -f ".env" ]; then
    cp .env.example .env
    chmod 600 .env
    echo "📝 Arquivo .env criado a partir do .env.example."
else
    echo "✅ Arquivo .env já existe."
fi

echo ""
echo "══════════════════════════════════════════════════════════════"
echo "  🚀 Provisionamento concluído!"
echo "══════════════════════════════════════════════════════════════"
if [ "$NEED_RELOGIN" = true ]; then
    echo "1. Saia e entre novamente no SSH (ou rode 'newgrp docker') para aplicar permissões do Docker."
fi
echo "2. Edite suas credenciais:  nano ${PROJECT_DIR}/.env"
echo "3. Suba o bot:"
echo "   • Com Lavalink externo (Always Free):  docker compose up -d --build"
echo "   • Com Lavalink próprio na VM:          docker compose --profile lavalink up -d --build"
echo "4. Acompanhe os logs:       docker compose logs -f bot"
echo "══════════════════════════════════════════════════════════════"
