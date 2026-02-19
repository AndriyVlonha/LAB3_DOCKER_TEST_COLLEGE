# Зібрати образи і запустити всі сервіси
docker-compose up --build

# Запустити у фоні
docker-compose up -d --build

# Зупинити
docker-compose down

# Зупинити + видалити томи (скидає лічильник Redis)
docker-compose down -v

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