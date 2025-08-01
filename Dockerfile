# --- Stage 1: Builder ---
FROM php:8.2-cli AS builder

# Install dependencies and Composer
RUN apt-get update && apt-get install -y unzip git curl

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /app

# Copy composer files and install deps
COPY composer.json .
RUN composer install --no-dev --optimize-autoloader

# Copy application files
COPY . .

# --- Stage 2: Runtime ---
FROM php:8.2-cli

# Set working directory
WORKDIR /app

# Copy necessary artifacts from builder
COPY --from=builder /app /app

# Run application by default
CMD ["php", "index.php"]
