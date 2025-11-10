# Base image
FROM python:3.11-slim

# Configure env
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY backend ./backend
COPY .env .env

# Create data directories
RUN mkdir -p backend/data/documents backend/data/chroma

# Expose FastAPI port
EXPOSE 8000

# Default command
CMD ["python", "backend/main.py"]
