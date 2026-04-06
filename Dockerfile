# Dockerfile для Next.js приложения Unaa
# Многоступенчатая сборка для оптимизации размера образа

# ======================================
# Stage 1: Dependencies
# ======================================
FROM node:20-alpine AS deps

# Установка необходимых системных зависимостей
RUN apk add --no-cache libc6-compat

WORKDIR /app

# Копируем файлы зависимостей
COPY package.json package-lock.json* ./

# Устанавливаем зависимости
RUN npm ci

# ======================================
# Stage 2: Builder
# ======================================
FROM node:20-alpine AS builder

WORKDIR /app

# Копируем зависимости из предыдущего stage
COPY --from=deps /app/node_modules ./node_modules

# Копируем все файлы проекта
COPY . .

# Переменные окружения должны быть доступны во время билда
# Они будут переданы через docker-compose или Coolify
ARG NEXT_PUBLIC_API_BASE_URL
ARG NEXT_PUBLIC_TRACKING_APP_URL
ARG NEXT_PUBLIC_DOMAIN

ENV NEXT_PUBLIC_API_BASE_URL=$NEXT_PUBLIC_API_BASE_URL
ENV NEXT_PUBLIC_TRACKING_APP_URL=$NEXT_PUBLIC_TRACKING_APP_URL
ENV NEXT_PUBLIC_DOMAIN=$NEXT_PUBLIC_DOMAIN

# Собираем Next.js приложение
RUN npm run build

# ======================================
# Stage 3: Runner
# ======================================
FROM node:20-alpine AS runner

WORKDIR /app

# Создаем непривилегированного пользователя
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

# Копируем необходимые файлы из builder
COPY --from=builder /app/public ./public
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static

# Устанавливаем правильного владельца файлов
RUN chown -R nextjs:nodejs /app

# Переключаемся на непривилегированного пользователя
USER nextjs

# Открываем порт
EXPOSE 3000

ENV PORT=3000
ENV HOSTNAME="0.0.0.0"

# Запускаем приложение
CMD ["node", "server.js"]
