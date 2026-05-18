FROM node:20-bullseye-slim

RUN apt-get update && apt-get install -y \
    ffmpeg \
    git \
    python3 \
    curl \
    && curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/Dr-Djibi/Menma-MD.git /menma_bot

WORKDIR /menma_bot

RUN npm install

EXPOSE 3000

CMD ["npm", "start"]
