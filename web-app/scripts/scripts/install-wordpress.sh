#!/bin/bash

sudo apt update
sudo apt install php php-mysql php-curl php-gd php-mbstring php-xml php-zip unzip wget -y

cd /tmp
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz

sudo cp -r wordpress/* /var/www/html/
sudo chown -R www-data:www-data /var/www/html/
sudo systemctl restart apache2
