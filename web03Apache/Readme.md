# web03Apache

## 概要
- Apache でバーチャルホストを起動する
- Apache のコンテナを1個起動
- そのコンテナの中で，ポート番号の異なるバーチャルホストを複数起動する
- それぞれ別のサービスを提供する

  - http://localhost:80/
  - http://localhost:8000/
  - http://localhost:9000/

- Web ページのコンテンツは web 以下のフォルダにそれぞれ保存する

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
