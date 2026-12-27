server {
	server_name kazka.org.ua;

	root /home/kazka/kazka.org.ua/public;
	index idx.htm;
	charset utf-8;

	access_log /var/log/nginx/kazka.org.ua.access.log;
	error_log  /var/log/nginx/kazka.org.ua.error.log;

	ssi on;

	gzip_types text/css application/javascript image/svg+xml application/manifest+json;

	# включення SSI доступні лише як підзапити
	location /_inc/ {
		internal;
	}

	# для перевірки домену під час отримання сертифіката
	location ^~ /.well-known/acme-challenge/ {
		try_files $uri =404;
	}

	location ~ /\. {
		deny all;
	}

	location = /img/favicon/site.webmanifest {
		types { }
		default_type application/manifest+json;
	}

	location ~* \.(css|js|ico|png|jpg|svg)$ {
		expires 7d;
	}

    listen [::]:443 ssl; # managed by Certbot
    listen 443 ssl; # managed by Certbot
    ssl_certificate /etc/letsencrypt/live/kazka.org.ua/fullchain.pem; # managed by Certbot
    ssl_certificate_key /etc/letsencrypt/live/kazka.org.ua/privkey.pem; # managed by Certbot
    include /etc/letsencrypt/options-ssl-nginx.conf; # managed by Certbot
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem; # managed by Certbot

}

server {
	listen 80;
	listen [::]:80;
	server_name www.kazka.org.ua;
	return 301 $scheme://kazka.org.ua$request_uri;
}
server {
    if ($host = kazka.org.ua) {
        return 301 https://$host$request_uri;
    } # managed by Certbot


	listen 80;
	listen [::]:80;
	server_name kazka.org.ua;
    return 404; # managed by Certbot

}
