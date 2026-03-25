rm -rf /var/www/bullethero.space
rm -rf /var/www/bullethero.ru
rm -rf /var/www/www.bullethero.space

docker rm bullethero.space

rm -rf /etc/nginx/sites-available/bullethero.space
rm -rf /etc/nginx/sites-available/bullethero.ru
rm -rf /etc/nginx/sites-available/www.bullethero.space

rm -rf /etc/nginx/sites-enabled/bullethero.space
rm -rf /etc/nginx/sites-enabled/bullethero.ru
rm -rf /etc/nginx/sites-enabled/www.bullethero.space
