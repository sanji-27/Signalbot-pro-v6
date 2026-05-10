FROM python:3.11-slim

WORKDIR /app

# Install build tools just in case
RUN apt-get update && apt-get install -y --no-install-recommends gcc && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --prefer-binary -r requirements.txt

COPY . .
RUN mkdir -p logs

EXPOSE 10000

CMD gunicorn main:flask_app --bind 0.0.0.0:${PORT:-10000} --workers 1 --threads 4 --timeout 120
