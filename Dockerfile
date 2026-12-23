FROM php:8.3-apache

# Install PDO and the MySQL driver
RUN docker-php-ext-install pdo pdo_mysql
