FROM node:20-alpine

ARG NODE_ENV=development
ARG VITE_API_URL=http://localhost:3001
ARG VITE_SERVER_PORT=3001

ENV NODE_ENV=$NODE_ENV
ENV VITE_API_URL=$VITE_API_URL
ENV VITE_SERVER_PORT=$VITE_SERVER_PORT

WORKDIR /app

COPY package*.json ./

RUN npm ci || npm install

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]