FROM node:22-bookworm-slim

ENV NODE_ENV=production
ENV PORT=8080
ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip ffmpeg curl ca-certificates tini \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY requirements-instagram.txt ./
RUN pip3 install --no-cache-dir --break-system-packages -r requirements-instagram.txt

COPY . .

RUN mkdir -p /app/tmp /app/data

EXPOSE 8080

CMD ["node", "server.js"]
