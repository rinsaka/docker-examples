ARG IMAGE

FROM ${IMAGE}

RUN apt-get update \
    && apt-get install -y git curl zip unzip node.js npm \
    && docker-php-ext-install pdo_mysql \
    && npm install -g n \
    && n stable \
    && n latest \
    && ln -sf /usr/local/bin/node /usr/bin/node \
    && ln -sf /usr/local/bin/npm /usr/bin/npm \
    && php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
    && php composer-setup.php \
    && php -r "unlink('composer-setup.php');" \
    && mv composer.phar /usr/local/bin/composer

WORKDIR /var/www
