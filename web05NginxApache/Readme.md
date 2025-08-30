# web05NginxApache

## 概要
- Nginx のリバースプロキシ
- Apache のコンテナを複数起動し /site-a/ と /site-b/ を運用する

  - http://localhost/
  - http://localhost/site-a/
  - http://localhost/site-b/

- Nginx が 80 ポートでサービスを提供し，ロケーションごとに，7000, 8000, 9000 ポートの Apache に転送する
- Web サービスは Apache のコンテナが担当する

## 起動と停止

```
docker compose up -d
docker container ls
docker compose stop
docker container ls -a
```

## 参考

- ログは Nginx と Apache のそれぞれで取得
- Apache のログもコンテナごとに取得
