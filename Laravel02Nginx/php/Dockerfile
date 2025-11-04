ARG IMAGE

FROM ${IMAGE}

RUN apt-get update \
    && apt-get install -y git curl zip unzip \
    && docker-php-ext-install pdo_mysql

WORKDIR /var/www
