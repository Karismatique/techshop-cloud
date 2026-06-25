# ===================== STAGE 1: BUILD =====================
FROM node:20-alpine AS builder

WORKDIR /app

# Copier les fichiers de dépendances (optimisation cache)
COPY package*.json ./

# Installer les dépendances (production uniquement)
RUN npm ci --only=production && npm cache clean --force

# ===================== STAGE 2: FINAL =====================
FROM node:20-alpine

# Créer un utilisateur non-root
RUN addgroup -g 1001 -S nodejs && adduser -S nodejs -u 1001

WORKDIR /app

# Copier les dépendances depuis le stage build
COPY --from=builder --chown=nodejs:nodejs /app/node_modules ./node_modules

# Copier le code source
COPY --chown=nodejs:nodejs . .

# Healthcheck
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

# Changer d'utilisateur
USER nodejs

EXPOSE 3000

CMD ["node", "server.js"]