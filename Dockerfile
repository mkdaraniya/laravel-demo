# Use official PHP image
FROM php:8.3-fpm

# Set working directory
WORKDIR /var/www

# Install build dependencies and PHP extensions
RUN apt-get update && apt-get install -y \
    build-essential \
    autoconf \
    pkg-config \
    libpng-dev \
    libjpeg-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    curl \
    git \
    libzip-dev \
    libpq-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip

# install redis php extension via pecl and enable it
RUN pecl install redis \
    && docker-php-ext-enable redis

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copy existing application directory
COPY . /var/www

# Set permissions
RUN chown -R www-data:www-data /var/www

# Expose port (not needed for fpm but good practice)
EXPOSE 9000
