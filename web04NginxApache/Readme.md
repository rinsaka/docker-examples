# web04NginxApache

## 概要
- Nginx のリバースプロキシ
- Apache のバーチャルホストの組合せで /site-a/ と /site-b/ を運用する

  - http://localhost/
  - http://localhost/site-a/
  - http://localhost/site-b/

- Nginx が 80 ポートでサービスを提供し，ロケーションごとに，7000, 8000, 9000 ポートの Apache に転送する
- Web サービスは Apache のバーチャルホストが担当する

## 起動と停止

```
docker compose up -d
docker container ls
docker compose stop
docker container ls -a
```

## 参考
- access_log にはポート番号も表示されるように httpd.conf を次のように変更

```
# LogFormat "%h %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-Agent}i\"" combined
LogFormat "%h %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-Agent}i\" %{local}p" combined
```

- ログは Nginx と Apache のそれぞれで取得
