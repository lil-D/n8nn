FROM node:18-bullseye

# Install ffmpeg
RUN apt-get update && apt-get install -y ffmpeg && apt-get clean

# Buat folder kerja
WORKDIR /app

# Install n8n langsung dari npm
RUN npm install -g n8n

EXPOSE 5678

# Jalankan n8n
CMD ["n8n"]
