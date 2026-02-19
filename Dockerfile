FROM python:3.11-slim AS builder

WORKDIR /build

COPY app/requirements.txt .

# Встановлюємо залежності у локальну папку (без системного pip)
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt


FROM python:3.11-slim AS runtime

LABEL maintainer="Student CHNU"
LABEL description="Lab3 — Flask App for Docker Compose"

# Створюємо непривілейованого користувача (безпека)
RUN useradd --no-create-home --shell /bin/false appuser

WORKDIR /app

# Копіюємо встановлені пакети зі stage builder
COPY --from=builder /install /usr/local

# Копіюємо код додатку (включно з templates/ та static/)
COPY app/ .

# Передаємо права користувачу
RUN chown -R appuser:appuser /app

USER appuser

EXPOSE 5000

# Перевірка здоров'я контейнера
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/')" || exit 1

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "--timeout", "60", "--access-logfile", "-", "app:app"]