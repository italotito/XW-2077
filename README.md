<div align="center">
  <img src="assets/logo.png" alt="XW-2077 Logo" width="180"/>

  # XW-2077 BOT ⚡
  **Bot de Discord modular em Python com estética Cyberpunk**

  [![Python](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/downloads/)
  [![discord.py](https://img.shields.io/badge/discord.py-2.5+-blue.svg)](https://github.com/Rapptz/discord.py)
  [![Wavelink](https://img.shields.io/badge/Wavelink-3.x-cyan.svg)](https://wavelink.dev/)
</div>

<img src="assets/banner.png" alt="XW-2077 Banner" width="100%"/>

---

## 🛠️ Funcionalidades

Todos os comandos utilizam **Slash Commands (`/`)** e interface interativa (botões, menus e modais):

| Módulo | Principais Comandos | Destaques |
| :--- | :--- | :--- |
| 🎵 **Música** | `/play`, `/pause`, `/skip`, `/queue`, `/loop`, `/volume`, `/seek` | Lavalink v4 + Wavelink 3.x + `yt-cipher` + OAuth2, player com botões e fila paginada |
| 🛡️ **Moderação** | `/ban`, `/kick`, `/mute`, `/warn`, `/warnings`, `/purge`, `/lock` | Confirmação por botões, timeout nativo e histórico de avisos no SQLite |
| 📊 **Níveis & XP** | `/rank`, `/leaderboard`, `/setxp`, `/resetxp` | XP por mensagem com cooldown (60s), barra de progresso e ranking paginado |
| 🎫 **Tickets** | `/ticket setup`, `/ticket close`, `/ticket add`, `/ticket remove` | Painel persistente, canais privados por categoria e geração de transcript |
| 👋 **Welcome** | `/welcome setup`, `/welcome message`, `/welcome toggle`, `/welcome test` | Embeds de entrada/saída personalizáveis e auto-role |
| 🎮 **Diversão** | `/tictactoe`, `/trivia`, `/poll`, `/rps`, `/8ball`, `/roll`, `/meme` | Jogo da Velha 3x3, quiz com timer e enquetes em tempo real |
| 🔧 **Utilitários** | `/help`, `/ping`, `/userinfo`, `/serverinfo`, `/avatar`, `/embed` | Menu `/help` por categoria e criador de embeds via modal |

---

## ⚙️ Rodar Localmente

1. **Clone e instale as dependências:**
   ```bash
   git clone https://github.com/italotito/XW-2077.git
   cd XW-2077
   pip install -r requirements.txt
   ```
2. **Configure o `.env`** (baseado em `.env.example`):
   ```env
   DISCORD_BOT_TOKEN=seu_token_aqui
   LAVALINK_URI=http://localhost:2333
   LAVALINK_PASSWORD=sua_senha_aqui
   ```
3. **Inicie o bot:**
   ```bash
   python main.py
   ```
   *(Ative **Message Content Intent** e **Server Members Intent** no Discord Developer Portal.)*

---

## ☁️ Hospedagem no Google Cloud (Compute Engine)

Configurado para rodar 24/7 via **Docker Compose** em uma VM `e2-micro` (**Always Free** do GCP em `us-central1`, `us-east1` ou `us-west1` com disco `pd-standard` de até 30 GB).

### 1. Criar a VM
```bash
gcloud compute instances create xw2077-bot \
  --zone=us-central1-a \
  --machine-type=e2-micro \
  --boot-disk-size=20GB \
  --boot-disk-type=pd-standard \
  --image-family=ubuntu-2404-lts-amd64 \
  --image-project=ubuntu-os-cloud
```

### 2. Provisionar Docker + Swap (2 GB)
Conecte na VM via SSH e execute:
```bash
git clone https://github.com/italotito/XW-2077.git ~/XW-2077-BOT
cd ~/XW-2077-BOT
chmod +x deploy/gcp-setup.sh
./deploy/gcp-setup.sh
```
*(Saia e entre novamente no SSH após o script para aplicar o grupo `docker`.)*

### 3. Configurar `.env` e Subir os Containers
Edite `nano ~/XW-2077-BOT/.env` com `DISCORD_BOT_TOKEN`, `LAVALINK_URI` e `LAVALINK_PASSWORD`:

- **Bot + Lavalink v4 + `yt-cipher` na mesma VM** *(defina `LAVALINK_URI=http://lavalink:2333`)*:
  ```bash
  docker compose --profile lavalink up -d --build
  ```
- **Apenas o Bot** *(usando Lavalink externo)*:
  ```bash
  docker compose up -d --build
  ```

> **Áudio do YouTube (OAuth2):** na primeira execução com Lavalink local, rode `docker compose logs lavalink`, abra o link `https://www.google.com/device` com uma conta Google secundária e insira o código exibido. Depois salve o token gerado em `YOUTUBE_REFRESH_TOKEN` no `.env` e reinicie o Lavalink.

### 4. Comandos Úteis & CI/CD
```bash
docker compose --profile lavalink ps      # Status dos serviços
docker compose logs -f bot                # Logs do bot em tempo real
docker compose restart bot                # Reiniciar o bot
```
Para deploy automático a cada `git push` na `main` (`.github/workflows/gcp-deploy.yml`), adicione nos **Secrets** do GitHub: `GCP_VM_HOST`, `GCP_VM_USER` e `GCP_SSH_KEY` (e opcionalmente a variable `USE_LOCAL_LAVALINK = true`).

---

## 📂 Estrutura do Projeto

```text
├── main.py                        # Entrada do bot e sincronização de slash commands
├── config.py                      # Configurações centrais e paleta de cores
├── Dockerfile                     # Imagem Python 3.11 + FFmpeg + healthcheck
├── docker-compose.yml             # Stack Docker: bot + lavalink + yt-cipher
├── deploy/
│   ├── gcp-setup.sh               # Provisionamento automático da VM (Swap + Docker)
│   └── lavalink-application.yml   # Config do Lavalink v4 (youtube-plugin 1.18.2 + remoteCipher)
├── cogs/                          # Módulos (music, moderation, fun, leveling, tickets, welcome, utility)
├── utils/                         # Database SQLite (aiosqlite), embeds e constantes
├── assets/                        # Logo, banner e ícones cyberpunk
└── data/                          # Banco xw2077.db e logs (volume persistente)
```
