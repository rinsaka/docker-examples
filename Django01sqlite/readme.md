# Django01sqlite
## 概要
Docker+Django+Nginx+SQLite+Gunicornで環境を構築する．

## Django のプロジェクトを git clone する
- Django プロジェクトは django/code/ 以下に設置するようにディレクトリ名を変更する
-
```
cd django
git clone https://github.com/rinsaka/django_comment2022.git
mv django_comment2022 code
```


## コンテナの起動

```
docker compose up -d
```



- コンテナにログインするコマンド
```
docker compose exec python_app /bin/bash  <<-- docker-compose.yml のサービス名
docker exec -it python_app_01 /bin/bash  <<-- container_name
docker exec -it 074555c4cac9 /bin/bash
```

- データベースのマイグレーション（一度だけ実施する）

```
python manage.py showmigrations
python manage.py migrate
python manage.py loaddata comments/fixtures/comments-data.json
```

- 接続
  - http://localhost/

- ソースの変更後はその都度再起動が必要です．
```
docker compose restart python_app      <<-- docker-compose.yml のサービス名
docker container restart python_app_01  <<-- コンテナ名
```
