# Use specific patched version (more secure)
FROM node:18.20.4-alpine3.19

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

USER node

EXPOSE 3000

CMD ["npm", "start"]