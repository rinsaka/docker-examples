# web01Nginx

## 概要
- nginx 単体の Web サーバ
- コンテンツとログを ./web フォルダ以下に置く
- ローカルの index.html を編集・保存したら，直ちにwebコンテンツが更新されることに注意しよう


## 起動と停止

```
docker compose up -d
docker container ls
docker compose stop
docker container ls -a
```


## 起動と終了（コンテナの廃棄）

```
docker compose up -d
docker container ls
docker compose down
docker container ls -a
```

## コンテナにログインする

```
docker compose up -d
docker container ls
docker exec -it nginx1 /bin/bash


docker compose stop
docker container ls -a
```
