# kazka.org.ua

Статичний сайт із SSI. Вебкорінь — `public/`, індексний файл — `idx.htm`.

## Встановлення (Ubuntu 24.04, Nginx)

```
sudo git clone https://github.com/olexsyn/kazka.org.ua /var/www/kazka.org.ua
sudo cp /var/www/kazka.org.ua/deploy/kazka.org.ua.conf /etc/nginx/sites-available/kazka.org.ua
sudo ln -s /etc/nginx/sites-available/kazka.org.ua /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx
```

PDF-файли в Git не зберігаються: їх треба скопіювати вручну в `public/`
за шляхами з `deploy/pdf-files.txt`.

## SSL (пізніше)

```
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d kazka.org.ua -d www.kazka.org.ua --redirect
```

Certbot змінить файл у `sites-available`: не перезаписуйте його копією з `deploy/`.

The default branch has been renamed!

`master` is now named `prod`

If you have a local clone, you can update it by running the following commands.

```
git branch -m master prod
git fetch origin
git branch -u origin/prod prod
git remote set-head origin -a
```
