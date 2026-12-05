# Production image for Coffee Shopp CRM (Next.js + Prisma + SQLite).
FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends openssl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json package-lock.json ./
COPY prisma ./prisma
RUN npm ci

COPY . .

# Build-time placeholders only; real values are supplied at runtime.
RUN DATABASE_URL="file:/tmp/build.db" AUTH_SECRET="build-time-placeholder" npm run build

ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME=0.0.0.0
EXPOSE 3000

RUN chmod +x docker-entrypoint.sh
ENTRYPOINT ["./docker-entrypoint.sh"]
