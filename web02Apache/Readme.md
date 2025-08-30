# web02Apache

## 概要
- Apache 単体の Web サーバ
- コンテンツとログを ./web フォルダ以下に置く
- ローカルの index.html を編集・保存したら，直ちにwebコンテンツが更新されることに注意しよう


## 起動と停止

```
docker compose up -d
docker container ls
docker compose stop
docker container ls -a
```

## 設定ファイルの取得方法（すでに取得しているので参考までに）
- apache
  - httpd.conf は Apache デフォルトのもの（起動後に下記の手順で）
  - ただし次の352行目だけを有効化してある

```
    CustomLog "logs/access_log" combined
```

- apache の設定ファイルを閲覧

  - 起動する
```
$ docker compose up -d
```

  - 起動中であることを確認
```
$ docker container ls
CONTAINER ID   IMAGE          COMMAND              CREATED         STATUS         PORTS                               NAMES
0df6de746ab1   httpd:latest   "httpd-foreground"   4 minutes ago   Up 4 minutes   0.0.0.0:80->80/tcp, :::80->80/tcp   apache2
```

  - コンテナに接続
```
$ docker exec -it apache2 /bin/bash
root@0df6de746ab1:/usr/local/apache2#
```

  - コンテナで作業
```
root@0df6de746ab1:/usr/local/apache2/conf# pwd
/usr/local/apache2/conf
root@0df6de746ab1:/usr/local/apache2/conf# ls
extra  httpd.conf  magic  mime.types  original
root@0df6de746ab1:/usr/local/apache2/conf#
```

  - コンテナから直接ファイルをコピーすることもできる
```
$ docker cp apache2:/usr/local/apache2/conf/httpd.conf ./
```
