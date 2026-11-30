FROM node:24-alpine

WORKDIR /app

COPY package*.json ./

Run npm ci --omit=dev

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
