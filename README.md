# 🐳 Лабораторна робота №3 — Docker Compose

## Стек
| Сервіс | Образ | Роль |
|--------|-------|------|
| Flask  | python:3.11-slim | Веб-додаток |
| Nginx  | nginx:alpine | Реверс-проксі |
| Redis  | redis:7-alpine | База даних |

## Запуск

```bash
# Зібрати образи і запустити всі сервіси
docker-compose up --build

# Запустити у фоні
docker-compose up -d --build

# Зупинити
docker-compose down

# Зупинити + видалити томи (скидає лічильник Redis)
docker-compose down -v
```

## Корисні команди

```bash
# Статус контейнерів (включно з healthcheck)
docker-compose ps

# Логи всіх сервісів
docker-compose logs -f

# Логи конкретного сервісу
docker-compose logs -f flask
docker-compose logs -f nginx
docker-compose logs -f redis

# Зайти всередину контейнера
docker-compose exec flask sh
docker-compose exec redis redis-cli

# Переглянути споживання ресурсів
docker stats

# Перебудувати тільки один сервіс
docker-compose up -d --build flask
```

## Маршрути

| URL | Опис |
|-----|------|
| http://localhost:8080 | Головна сторінка |
| http://localhost:8080/api/info | JSON з інформацією про сервіс |
| http://localhost:8080/api/counter | Лічильник відвідувань (Redis) |