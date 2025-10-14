# Django03API
## 概要
- Docker+Django+Nginx+MySQL+Gunicornで環境を構築する
- このとき，Django のプロジェクトは2個動作させる
- コメント掲示板とそのAPIバージョン
- ただし，データベースを共有するので，一方のプロジェクトでデータを登録・変更するとそれが他方でもリアルタイムに反映される

## 準備
- .env を作成する
  - .env.example をコピーして利用する


## Django のプロジェクトを git clone する

```
cd django
git clone https://github.com/rinsaka/django_comment2022_mysql.git
cd django_comment2022_mysql/
cp .env.example .env
vim .env
cd ..
git clone https://github.com/rinsaka/django_comment_api_mysql.git
cd django_comment_api_mysql/
cp .env.example .env
vim .env
```

- .env
  - DB_USER, DB_PASSWORD は docker の .env と同じ設定に
  - サブディレクトリに公開する設定も APP_URL に

- django_comment_2022_mysql/.env

```
# 公開する URL をサブディレクトリにする場合は APP_URL に指定する
# APP_URL=
APP_URL=/django_comment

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

- django_comment_api_mysql/.env

```
# 公開する URL をサブディレクトリにする場合は APP_URL に指定する
# APP_URL=
APP_URL=/django_comment_api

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


# ローカル開発用
DJANGO_ENV=development
DJANGO_USE_HTTPS=False

# 本番環境用
# DJANGO_ENV=production
# DJANGO_USE_HTTPS=True
```

## コンテナの起動
- 起動後、pip install などにそこそこ時間がかかるので、Docker Desktop などで状況を確認すると良い
```
docker compose up -d
```


- Pythonコンテナにログインするコマンド
```
docker compose exec python_app /bin/bash     <<--- docker-compose.yml のサービス名を指定する場合
docker exec -it python_app_03 /bin/bash  <<--- コンテナ名を指定する場合
```

- データベースコンテナにログインするコマンド
```
docker compose exec mysql /bin/bash
docker exec -it python_mysql_03 /bin/bash
```

- データベースのマイグレーションとテストデータの投入
  - どちらかのコンテナで実行するだけで良い
  - データベースは共有しているので

```
docker compose exec python_app /bin/bash
python manage.py showmigrations
python manage.py migrate
python manage.py loaddata comments/fixtures/comments-data.json
exit
exit
```

- API について，Google Chromeでは接続できないことがある（Omarchy のブラウザなどで問題が発生する）
- その場合は Firefox など他のブラウザで


- API への接続コマンド
```
curl http://localhost/django_comment_api/comments/
curl -X POST -d "title=API新規投稿" -d "body=本文です" http://localhost/django_comment_api/comments/
```
