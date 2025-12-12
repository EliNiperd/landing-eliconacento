# Etapa 1: Build
FROM node:20-alpine AS builder

WORKDIR /app

# Copiar package.json e instalar dependencias
COPY package*.json ./
RUN npm install

# Copiar el resto del código
COPY . .

# Build de producción
RUN npm run build

# Etapa 2: Imagen final
FROM node:20-alpine AS runner

WORKDIR /app

# Copiar el output standalone
COPY --from=builder /app/.next/standalone ./

# Copiar archivos estáticos
COPY --from=builder /app/.next/static ./.next/static
COPY --from=builder /app/public ./public

# Exponer el puerto
EXPOSE 3000

# Comando de inicio
CMD ["node", "server.js"]
