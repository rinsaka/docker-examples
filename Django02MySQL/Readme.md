# Django02MySQL
## 概要
Docker+Django+Nginx+MySQL+Gunicornで環境を構築する。


## 準備
- .env を作成する
  - .env.example をコピーして利用する


## Django のプロジェクトを git clone する
- Django プロジェクトは django/code/ 以下に設置するようにディレクトリ名を変更する
-
```
cd django
git clone https://github.com/rinsaka/django_comment2022_mysql.git
mv django_comment2022_mysql code
cd code
cp .env.example .env
vim .env
```

- .env
  - DB_USER, DB_PASSWORD は docker の .env と同じ設定に

```
# 公開する URL をサブディレクトリにする場合は APP_URL に指定する
APP_URL=
# APP_URL=/django_comment

# Falseにすると本番環境としてエラーページが 404 ページになる
DEBUG=True
# DEBUG=False

# データベースを sqlite か mysql のどちらかを選ぶ
# mysql の場合は DB_NAME 以下の設定も必要

# DB=sqlite

DB=mysql
DB_NAME=django-comments
DB_USER=docker-user
DB_PASSWORD=password
DB_HOST=mysql
DB_PORT=3306
```


## コンテナの起動

```
docker compose up -d
```

- データベースコンテナにログインするコマンド
```
docker compose exec mysql /bin/bash     <<--- docker-compose.yml のサービス名を指定する場合
docker exec -it python_mysql_02 /bin/bash  <<--- コンテナ名を指定する場合
docker exec -it 95f0cf91a546 /bin/bash  <<--- コンテナIDを指定する場合
```

- Pythonコンテナにログインするコマンド
```
docker compose exec python_app /bin/bash
docker exec -it python_app_02 /bin/bash
docker exec -it 074555c4cac9 /bin/bash
```

- Pythonコンテナでマイグレーションを実行（初回のみ）
```
python manage.py showmigrations
python manage.py migrate
python manage.py loaddata comments/fixtures/comments-data.json
```

- 接続
  - http://localhost/

