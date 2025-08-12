FROM node:18-bullseye

# Install ffmpeg
RUN apt-get update && apt-get install -y ffmpeg

# Clone n8n source code
RUN git clone https://github.com/n8n-io/n8n.git /app
WORKDIR /app

# Install dependencies
RUN npm install

# Expose default n8n port
EXPOSE 5678

# Start n8n
CMD ["npx", "n8n"]
