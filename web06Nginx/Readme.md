# web06Nginx

## 概要
- Nginx のリバースプロキシ
- Ngin のコンテナを複数起動し /site-a/ と /site-b/ を運用する

  - http://localhost/
  - http://localhost/site-a/
  - http://localhost/site-b/

- Nginx のリバースプロキシが 80 ポートでサービスを提供し，ロケーションごとに，7000, 8000, 9000 ポートの Nginx に転送する
- Web サービスは Nginx のコンテナが担当する

## 起動と停止

```
docker compose up -d
docker container ls
docker compose stop
docker container ls -a
```

## 参考

- ログは Nginx コンテナごとにそれぞれで取得
- リバースプロキシ側ではまとめてログを取得
