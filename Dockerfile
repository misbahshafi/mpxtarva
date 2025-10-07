FROM node:20-alpine AS deps
WORKDIR /app
# Copy manifest; if package-lock.json doesn't exist, npm install will still work
COPY package.json .
COPY package-lock.json* .
COPY .npmrc* .
# Use npm install (not ci) to support repos without a lockfile
RUN npm install --no-audit --no-fund

FROM node:20-alpine AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY package.json ./
COPY tsconfig.json ./
COPY src ./src
RUN npm run build

FROM node:20-alpine AS runner
ENV NODE_ENV=production
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY package.json ./
COPY dist ./dist
EXPOSE 3000
CMD ["node", "dist/index.js"]


