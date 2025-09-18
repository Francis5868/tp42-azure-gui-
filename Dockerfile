# TP42 - Image Apache Hello World (Azure GUI)
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update -y && apt-get install -y apache2 && rm -rf /var/lib/apt/lists/*
RUN bash -lc 'echo "Hello World from Azure!" > /var/www/html/index.html'
RUN a2enmod rewrite && chown -R www-data:www-data /var/www
ENV APACHE_RUN_USER=www-data
ENV APACHE_RUN_GROUP=www-data
ENV APACHE_LOG_DIR=/var/log/apache2
EXPOSE 80
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
