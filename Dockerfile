FROM node:22-alpine
LABEL org.opencontainers.image.source=https://github.com/Cristian82-a/peliculas-docker
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY . .
USER node
EXPOSE 3000
CMD ["node", "app.js"]

