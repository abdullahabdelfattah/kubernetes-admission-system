FROM php:8.3-apache

# Enable Apache modules for proxying
RUN a2enmod proxy proxy_http

# Configure reverse proxy to backend service
RUN echo 'ProxyPass /admission.php http://app-service:8080/admission.php\n\
ProxyPassReverse /admission.php http://app-service:8080/admission.php' \
    >> /etc/apache2/apache2.conf

COPY . /var/www/html/
EXPOSE 80
CMD ["apache2-foreground"]
