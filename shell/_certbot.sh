# sudo certbot install --cert-name vertoker.net-0001
# sudo certbot --nginx -d vertoker.net -d www.vertoker.net -d vertoker.ru -d www.vertoker.ru -d vertoker.com -d www.vertoker.com
# sudo certbot renew

# Renewal is automatic via systemd timer, but you can add a cron job
#sudo crontab -e
# Add this line to run daily at 2 AM
#0 2 * * * /usr/bin/certbot renew --quiet --post-hook "docker restart vertoker.net"

# sudo certbot --nginx -d bullethero.space -d www.bullethero.space -d bullethero.ru -d www.bullethero.ru
sudo certbot --nginx -d bullethero.space -d www.bullethero.space
