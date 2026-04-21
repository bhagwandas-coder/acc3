FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV APP_DB_PATH=/app/data/accounting.db
ENV APP_HOST=0.0.0.0
ENV APP_PORT=8000

COPY . /app

RUN mkdir -p /app/data

EXPOSE 8000

CMD ["python", "run.py"]
