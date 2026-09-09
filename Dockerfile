FROM node:20-bookworm-slim

RUN apt-get update && apt-get install -y \
    ffmpeg \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /menma_bot

# Téléchargement du ZIP public (pas besoin d'auth git, aucun problème d'expiration)
RUN wget -q https://github.com/Dr-Djibi/Menma-MD/archive/refs/heads/main.zip -O update.zip \
    && unzip -q update.zip \
    && cp -rf Menma-MD-main/. . \
    && rm -rf update.zip Menma-MD-main

RUN npm install

EXPOSE 3000

CMD ["npm", "start"]
