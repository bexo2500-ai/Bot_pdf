FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Required by the bot's document conversion and PDF compression features.
RUN apt-get update && apt-get install -y --no-install-recommends \
    libreoffice-impress \
    ghostscript \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt ./requirements.txt
RUN python -m pip install --upgrade pip && pip install -r requirements.txt

COPY . .

RUN mkdir -p /app/temp /app/logs /app/data /app/sessions /app/storage

CMD ["python", "main.py"]
