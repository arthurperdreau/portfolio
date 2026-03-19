# Utilise PHP 8.3 avec FPM
FROM php:8.3-fpm

# Installer les dépendances système et extensions PHP nécessaires
RUN apt-get update && apt-get install -y \
    git unzip libpq-dev libicu-dev libzip-dev \
    && docker-php-ext-install pdo pdo_pgsql intl opcache zip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Installer Composer
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
    && php composer-setup.php --install-dir=/usr/local/bin --filename=composer \
    && rm composer-setup.php

# Définir le répertoire de travail
WORKDIR /var/www/html

# Copier uniquement les fichiers composer pour installer les dépendances
COPY composer.json composer.lock ./

# Installer les dépendances sans dev pour prod
RUN composer install --no-dev --optimize-autoloader

# Copier le reste du projet
COPY . .

# Permissions (Symfony écrit dans var/)
RUN mkdir -p var/cache var/log var/sessions \
    && chown -R www-data:www-data var \
    && chmod -R 775 var

# Exposer le port PHP-FPM
EXPOSE 9000

# Lancer PHP-FPM
CMD ["php-fpm"]
