FROM php:8.3-apache
RUN docker-php-ext-install mysqli && \
    apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-client less && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /root && \
    printf "[client]\nssl=0\n" > /root/.my.cnf
RUN echo "DirectoryIndex admission.php" > /etc/apache2/conf-enabled/directoryindex.conf
COPY . /var/www/html/
EXPOSE 80
