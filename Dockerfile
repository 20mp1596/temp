# Auto Sentry Django Application Dockerfile - FINAL VERSION
FROM python:3.11-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
ENV DEBIAN_FRONTEND=noninteractive

# Set work directory
WORKDIR /app

# Install system dependencies
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        default-libmysqlclient-dev \
        pkg-config \
        curl \
        wget \
        default-mysql-client \
        netcat-openbsd \
        git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY server/requirements.txt /app/requirements.txt

# Install Python dependencies (excluding Windows-specific packages)
RUN sed -i '/pywin32/d' /app/requirements.txt \
    && pip install --no-cache-dir -r /app/requirements.txt

# Add nvdlib for NVD API integration
RUN pip install nvdlib

# Copy project files including entrypoint.sh
COPY server/ /app/

# Ensure entrypoint.sh is executable and has correct line endings
RUN chmod +x /app/entrypoint.sh \
    && sed -i 's/\r$//' /app/entrypoint.sh

# Optional: verify entrypoint.sh exists
RUN ls -la /app/entrypoint.sh && head -5 /app/entrypoint.sh

# Create directories for media and static files
RUN mkdir -p /app/media /app/static

# Expose port
EXPOSE 8000

# Set the entrypoint
ENTRYPOINT ["/app/entrypoint.sh"]
