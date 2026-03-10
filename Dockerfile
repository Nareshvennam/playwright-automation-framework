FROM mcr.microsoft.com/playwright:v1.58.2-jammy

WORKDIR /app

COPY package.json package-lock.json* ./

RUN npm install

COPY . .

CMD ["sh", "-c", "node server.js & npx playwright test"]