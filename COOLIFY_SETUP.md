# Настройка переменных окружения в Coolify

## Как настроить проект в Coolify

### 1. Переменные окружения

В панели Coolify добавь следующие переменные окружения (Environment Variables):

```env
NEXT_PUBLIC_API_BASE_URL=https://your-api-domain.com
NEXT_PUBLIC_TRACKING_APP_URL=https://your-tracking-app.com
NEXT_PUBLIC_DOMAIN=your-api-domain.com
```

### 2. Описание переменных

- **NEXT_PUBLIC_API_BASE_URL** - Backend API URL (например: `https://ilovetalgat.cfd`)
- **NEXT_PUBLIC_TRACKING_APP_URL** - URL мобильного приложения для отслеживания (например: `https://octo-mobile.vercel.app`)
- **NEXT_PUBLIC_DOMAIN** - Доменное имя которое передается в tracking URL (например: `ilovetalgat.cfd`)

### 3. Преимущества такого подхода

✅ **Один инстанс** - один Docker контейнер обслуживает все запросы
✅ **Динамическая конфигурация** - меняй URL через Coolify без ребилда
✅ **Нет нагрузки на сервер** - один процесс Next.js для всех клиентов
✅ **Легкое управление** - все настройки в одном месте в Coolify

### 4. Как это работает

1. Все переменные с префиксом `NEXT_PUBLIC_` доступны в браузере
2. Next.js автоматически подставляет их во время билда
3. При изменении переменных в Coolify нужно сделать rebuild приложения
4. После rebuild все URL автоматически обновятся во всем приложении

### 5. Для разных инстансов (если нужно)

Если хочешь запустить несколько инстансов с разными настройками:

**Инстанс 1 (например для клиента А):**
```env
NEXT_PUBLIC_API_BASE_URL=https://client-a.com
NEXT_PUBLIC_DOMAIN=client-a.com
```

**Инстанс 2 (например для клиента Б):**
```env
NEXT_PUBLIC_API_BASE_URL=https://client-b.com
NEXT_PUBLIC_DOMAIN=client-b.com
```

### 6. Build команды в Coolify

**Install Command:**
```bash
npm install
```

**Build Command:**
```bash
npm run build
```

**Start Command:**
```bash
npm run start
```

**Port:** `3000`

### 7. Проверка переменных

После деплоя можешь проверить что переменные применились:
- Открой DevTools в браузере
- В консоли напиши: `console.log(process.env.NEXT_PUBLIC_API_BASE_URL)`
- Должен увидеть твой URL

---

**Важно:** После изменения переменных окружения в Coolify обязательно нужно сделать **Rebuild** приложения!
