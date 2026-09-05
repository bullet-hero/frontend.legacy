cp -rf ./../nginx/bullethero.space /etc/nginx/sites-available/bullethero.space
cp -rf ./../nginx/bullethero.ru /etc/nginx/sites-available/bullethero.ru
cp -rf ./../nginx/www.bullethero.space /etc/nginx/sites-available/www.bullethero.space

ln -s /etc/nginx/sites-available/bullethero.space /etc/nginx/sites-enabled
ln -s /etc/nginx/sites-available/bullethero.ru /etc/nginx/sites-enabled
ln -s /etc/nginx/sites-available/www.bullethero.space /etc/nginx/sites-enabled

docker build -t bullethero.space ./../
