FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    xz-utils \
    unzip \
    ca-certificates \
    && wget -q https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-amd64-static.tar.xz -O ffmpeg.tar.xz \
    && tar -xf ffmpeg.tar.xz \
    && mv ffmpeg-*-amd64-static/ffmpeg ffmpeg-*-amd64-static/ffprobe /usr/local/bin/ \
    && rm -rf ffmpeg.tar.xz ffmpeg-*-amd64-static /var/lib/apt/lists/*

WORKDIR /menma_bot

RUN wget -q https://github.com/Dr-Djibi/Menma-MD/archive/refs/heads/main.zip -O update.zip \
    && unzip -q update.zip \
    && cp -rf Menma-MD-main/. . \
    && rm -rf update.zip Menma-MD-main

RUN npm install --omit=dev --no-audit --no-fund

EXPOSE 3000

CMD ["npm", "start"]
