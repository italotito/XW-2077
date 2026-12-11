# Usa uma imagem oficial do Python, mais leve
FROM python:3.11-slim

# Variáveis de ambiente para otimizar o Python no Docker
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Define o diretório de trabalho no container
WORKDIR /app

# Instala dependências do sistema (ffmpeg é útil para manipulação de áudio)
RUN apt-get update && \
    apt-get install -y --no-install-recommends ffmpeg && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Copia os requirements primeiro (para usar cache do Docker)
COPY requirements.txt .

# Instala as dependências do Python
RUN pip install --no-cache-dir -r requirements.txt

# Copia todo o código do bot para o diretório de trabalho
COPY . .

# Cria a pasta data (montada como volume persistente no host)
RUN mkdir -p data

# Healthcheck leve em Python puro (verifica se main.py está ativo)
HEALTHCHECK --interval=60s --timeout=10s --start-period=30s --retries=3 \
  CMD python -c "import pathlib, sys; sys.exit(0 if any('main.py' in p.read_text(errors='ignore') for p in pathlib.Path('/proc').glob('[0-9]*/cmdline')) else 1)"

# Comando para iniciar o bot
CMD ["python", "main.py"]
