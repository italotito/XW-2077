<div align="center">
  <img src="assets/logo.png" alt="XW-2077 Logo" width="200"/>

  # XW-2077 BOT 🤖⚡
  
  **O Bot Cyberpunk Definitivo para o seu Servidor Discord**

  [![Python Version](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/downloads/)
  [![Discord.py](https://img.shields.io/badge/discord.py-2.5+-blue.svg)](https://github.com/Rapptz/discord.py)
  [![Wavelink](https://img.shields.io/badge/Wavelink-3.x-cyan.svg)](https://wavelink.dev/)
  [![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
</div>

---

<img src="assets/banner.png" alt="XW-2077 Banner" width="100%"/>

## 🌟 Sobre o Projeto (v2.0.0)

O **XW-2077** esta de volta recarregado!!! Agora completamente reestruturado para se tornar um bot de Discord moderno, modular e altamente interativo. Com uma estética **Cyberpunk**, ele traz as melhores tecnologias de 2026 para o seu servidor.

### 🚀 O que há de novo na v2.0.0?
- **Slash Commands (`/`)**: Todos os comandos foram migrados para Slash Commands nativos do Discord.
- **Arquitetura Modular (Cogs)**: Código organizado em 7 módulos independentes e fáceis de manter.
- **Música Premium**: Substituímos o antigo sistema de FFmpeg direto pelo poderoso **Lavalink v4 + Wavelink 3.x**. Qualidade de áudio superior, suporte a múltiplas plataformas (YouTube, Spotify, SoundCloud) e menor consumo de recursos.
- **UI Interativa**: Uso intensivo de Botões, Menus de Seleção (Dropdowns), Modais e Paginação.
- **Persistência de Dados**: Banco de dados **SQLite** integrado (via `aiosqlite`) para salvar níveis, XP, tickets e avisos (warns).
- **Novos Sistemas**: Níveis (Leveling), Tickets de Suporte, Boas-vindas (Welcome), e vários mini-jogos (Jogo da Velha, Trivia, Enquetes).
- **Estética Cyberpunk**: Todos os embeds, ícones e respostas foram estilizados com tema neon (Cyan, Magenta, Verde Neon).

---

## 🛠️ Funcionalidades Principais

O bot é dividido nas seguintes categorias (Cogs):

### 🎵 Música (`/play`, `/queue`, `/nowplaying`...)
- Player interativo com botões (`⏮️ ⏯️ ⏭️ 🔀 🔁 🔉 🔊 ⏹️ 📋`).
- Fila paginada.
- Barras de progresso e volume visuais.
- Suporte a loops (música ou fila) e shuffle.

### 🛡️ Moderação (`/ban`, `/kick`, `/mute`, `/warn`...)
- Banimentos e limpezas com botões de confirmação.
- Sistema de `timeout` nativo do Discord (Mute).
- Avisos (Warnings) salvos no banco de dados com histórico paginado.
- Lock/Unlock de canais e modo lento (`slowmode`).

### 🎮 Diversão (`/tictactoe`, `/trivia`, `/poll`, `/rps`...)
- **Jogo da Velha** com grid de botões 3x3 interativo.
- **Trivia** (Quiz) com timer e botões A/B/C/D.
- **Enquetes (Polls)** com barras de progresso que atualizam em tempo real.
- **Pedra, Papel e Tesoura (RPS)** com interações visuais e trash-talk cyberpunk.
- Bola 8, memes, piadas, rolagens de dados e mais.

### 📊 Níveis e XP (`/rank`, `/leaderboard`...)
- Ganho de XP por mensagens (com cooldown anti-spam).
- Rank card com barra de progresso visual.
- Leaderboard (Top 10) paginado com medalhas.
- Notificações de level-up.

### 🎫 Tickets de Suporte (`/ticket setup`...)
- Painel persistente de criação de tickets com botão.
- Canais privados gerados automaticamente por categoria (Suporte, Bug, Sugestão).
- Botões de controle dentro do ticket (Fechar, Adicionar Membro, Gerar Transcript).

### 👋 Boas-vindas (`/welcome setup`...)
- Embeds cyberpunk personalizados quando membros entram ou saem.
- Atribuição automática de cargo (Auto-role).
- Mensagens customizáveis com variáveis.

### 🔧 Utilitários (`/help`, `/serverinfo`, `/embed`...)
- Menu de Ajuda interativo organizado por categorias (Select Menu).
- Criação de embeds customizados via Modal.
- Informações detalhadas de usuários, avatares e do servidor.
- Ping visual indicando a qualidade da conexão.

---

## ⚙️ Como Instalar e Rodar

### Pré-requisitos
- Python 3.10 ou superior.
- Git.
- Servidor **Lavalink** (veja abaixo).

### 1. Clonar o Repositório e Instalar Dependências
```bash
git clone https://github.com/italotito/XW-2077-BOT.git
cd XW-2077-BOT
pip install -r requirements.txt
```

### 2. Configurar o `.env`
Renomeie o arquivo `.env.example` para `.env` e preencha com seus dados:
```env
# Token do seu bot do Discord
DISCORD_BOT_TOKEN=seu_token_aqui

# Configurações do servidor Lavalink
LAVALINK_URI=http://localhost:2333
LAVALINK_PASSWORD=youshallnotpass
```

### 3. Configurar o Lavalink (Obrigatório para Música)
O sistema de música exige um servidor Lavalink rodando em paralelo.
- Baixe a versão mais recente do [Lavalink (Lavalink.jar)](https://github.com/lavalink-devs/Lavalink/releases).
- Coloque o arquivo `application.yml` configurado na mesma pasta do `.jar`.
- Execute o Lavalink (requer Java 17+): `java -jar Lavalink.jar`.
- *(Dica: Se não quiser rodar localmente, existem servidores Lavalink públicos/gratuitos pela internet).*

### 4. Executar o Bot
```bash
python main.py
```
*Na primeira execução, o banco de dados `xw2077.db` será criado automaticamente na pasta `data/`.*

---

## ☁️ Hospedagem no Google Cloud (Compute Engine — Always Free)

O **XW-2077** está pronto para rodar 24/7 em uma VM **Google Cloud Compute Engine `e2-micro`** (elegível ao **Always Free Tier** — custo zero dentro dos limites do GCP) usando **Docker Compose** com volume persistente para o SQLite.

### ⚠️ Regras para manter Custo Zero (Always Free)
- **Região obrigatória:** `us-central1` (Iowa), `us-east1` (South Carolina) ou `us-west1` (Oregon).
- **Tipo de máquina:** `e2-micro` (2 vCPUs compartilhadas, 1 GB RAM).
- **Disco:** `pd-standard` (Standard Persistent Disk) de até **30 GB**.
- Configure um **Budget Alert** no Google Cloud Billing (ex: R$ 5,00) por segurança.

### 1. Criar a VM no Google Cloud
Pelo terminal local (com o `gcloud CLI` instalado) ou pelo console web:
```bash
gcloud compute instances create xw2077-bot \
  --zone=us-central1-a \
  --machine-type=e2-micro \
  --boot-disk-size=20GB \
  --boot-disk-type=pd-standard \
  --image-family=ubuntu-2404-lts-amd64 \
  --image-project=ubuntu-os-cloud
```

### 2. Provisionar a VM (Docker + Swap de 2 GB)
Conecte via SSH na VM, clone o repositório e rode o script de setup automático:
```bash
gcloud compute ssh xw2077-bot --zone=us-central1-a

# Dentro da VM:
git clone https://github.com/italotito/XW-2077-BOT.git
cd XW-2077-BOT
chmod +x deploy/gcp-setup.sh
./deploy/gcp-setup.sh
```
*(Saia e entre novamente no SSH após o script para aplicar a permissão do grupo `docker`.)*

### 3. Configurar o `.env` e Subir o Bot
Edite o arquivo `.env` na VM com o token do Discord e as credenciais do Lavalink:
```bash
nano ~/XW-2077-BOT/.env
```

Escolha como deseja subir o bot:
- **Opção A — Lavalink externo (recomendado para `e2-micro` Always Free):**
  ```bash
  docker compose up -d --build
  ```
- **Opção B — Bot + Lavalink v4 próprio na mesma VM** *(defina `LAVALINK_URI=http://lavalink:2333` no `.env`)*:
  ```bash
  docker compose --profile lavalink up -d --build
  ```

### 4. Comandos Úteis na VM
```bash
docker compose logs -f bot      # Ver logs em tempo real
docker compose restart bot      # Reiniciar o bot
docker compose ps               # Ver status e healthcheck
```

### 5. Deploy Automático via GitHub Actions (Opcional)
O workflow `.github/workflows/gcp-deploy.yml` atualiza o bot automaticamente a cada `git push` na branch `main`. Basta adicionar os **Secrets** em *Settings → Secrets and variables → Actions*:
- `GCP_VM_HOST`: IP externo da sua VM no Google Cloud.
- `GCP_VM_USER`: Usuário SSH da VM.
- `GCP_SSH_KEY`: Chave privada SSH autorizada na VM.
- *(Opcional)* Variable `USE_LOCAL_LAVALINK = true` caso use o Lavalink próprio da Opção B.

---

## 📂 Estrutura do Projeto

```text
XW-2077-BOT/
├── main.py                  # Ponto de entrada do bot
├── config.py                # Configurações centrais e cores
├── Dockerfile               # Imagem Docker otimizada com healthcheck
├── docker-compose.yml       # Orquestração do bot (+ profile opcional lavalink)
├── requirements.txt         # Dependências Python
├── .env.example             # Template de variáveis de ambiente
├── deploy/                  # Scripts e configs de deploy (Google Cloud)
│   ├── gcp-setup.sh         # Provisionamento automático da VM (Docker + Swap)
│   └── lavalink-application.yml
├── data/                    # Banco de dados SQLite e logs (volume persistente)
├── assets/                  # Imagens e ícones cyberpunk
├── utils/                   # Utilitários globais
│   ├── embeds.py            # Construtores de embeds cyberpunk
│   ├── database.py          # Gerenciador do SQLite (aiosqlite)
│   └── constants.py         # Constantes, fórmula de XP e ASCII art
└── cogs/                    # Módulos (Funcionalidades)
    ├── music.py             # Wavelink 3.x, Player Interativo
    ├── moderation.py        # Kick, Ban, Mute, Warns
    ├── fun.py               # Jogos, Memes, Trivia, Enquetes
    ├── utility.py           # Help, Userinfo, Ping, Embed
    ├── leveling.py          # XP, Ranks, Leaderboard
    ├── tickets.py           # Sistema de Suporte
    └── welcome.py           # Mensagens de Boas-vindas
```

---

<div align="center">
  <i>"Wake the f*** up, Samurai. We have a server to burn."</i><br><br>
  Criado para o ano de 2077.
</div>
