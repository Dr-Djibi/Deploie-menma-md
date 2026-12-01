FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    wget \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /menma_bot

# Téléchargement et extraction du dépôt
RUN wget -q https://github.com/Dr-Djibi/Menma-MD/archive/refs/heads/main.zip -O update.zip \
    && unzip -q update.zip \
    && cp -rf Menma-MD-main/. . \
    && rm -rf update.zip Menma-MD-main

# Installation des dépendances Node
RUN npm install --omit=dev --no-audit --no-fund

EXPOSE 3000

CMD ["npm", "start"]
