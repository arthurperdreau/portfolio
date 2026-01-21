FROM php:8.3-fpm

# Installer les dépendances nécessaires pour PostgreSQL
RUN apt-get update && apt-get install -y \
    git unzip libpq-dev \
 && docker-php-ext-install pdo pdo_pgsql

# Définir le répertoire de travail
WORKDIR /var/www/html

# Copier le code du projet dans le conteneur
COPY . .

# Commande par défaut pour démarrer PHP-FPM
CMD ["php-fpm"]
