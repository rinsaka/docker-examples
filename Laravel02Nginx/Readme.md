# Laravel02Nginx
- Laravel 本番環境

## MySQL への接続

```
docker compose exec mysql /bin/bash
```

## Git Clone

```
cd laravel
git clone git@github.com:rinsaka/laravel-comment-app-2025.git
mv laravel-comment-app-2025 example-laravel-app
cd example-laravel-app
cp .env.example .env
cd ..
cd ..
```

- laravel/example-laravel-app/.env

```
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=commentsDB
DB_USERNAME=docker-user
DB_PASSWORD=secret
```

```
docker compose down
cd laravel
cd example-laravel-app
```

- php composer のインストール

```
docker run --rm \
  -v $(pwd):/opt \
  -w /opt \
  laravelsail/php84-composer:latest \
  bash -c "composer install"
```

```
cd ..
cd ..
```


```
cd laravel/example-laravel-app
chmod -R 777 storage
cd ../../
```

```
docker compose up -d --build
```


- app に入る

```
docker compose exec app /bin/bash
cd html/
php --version
php artisan --version
php artisan key:generate
php artisan migrate
php artisan db:seed
exit
```

## 動作確認
- http://localhost/
