FROM node:20-alpine

ARG NODE_ENV=development
ARG SERVER_PORT=5000

ENV NODE_ENV=$NODE_ENV
ENV SERVER_PORT=$SERVER_PORT

WORKDIR /app

COPY package*.json ./

RUN npm ci || npm install

COPY . .

RUN mkdir -p dist

EXPOSE ${SERVER_PORT}

CMD ["sh", "-c", "npm run dev"]