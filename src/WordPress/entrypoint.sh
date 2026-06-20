#!/bin/sh

set -e

wp_path=/var/www/wordpress

until nc -z mariadb 3306; do
  echo "Waiting for database..."
  sleep 2
done

cd $wp_path

if [ ! -f wp-config.php ];
then
    wp --allow-root --path=$wp_path core download

    wp --allow-root --path=$wp_path config create \
        --dbname=wordpress \
        --dbuser=eazmir \
        --dbpass=12345 \
        --dbhost=mariadb
    
    wp --allow-root --path=$wp_path core install \
      --title=eazmir_webSite \
      --url=http://localhost:8080 \
      --admin_user=admin \
      --admin_password=admin \
      --admin_email=eazmir12@gmail.com

fi

exec php-fpm8.2 -F
# exec php-fpm8.3 -F


