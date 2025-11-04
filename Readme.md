# Docker のいろいろ
- 2025/08/27

## web01Nginx
- [Nginx 単体の Web サーバ](web01Nginx/Readme.md)

## web02Apache
- [Apache 単体の Web サーバ](web02Apache/Readme.md)

## web03Apache
- [Apache でバーチャルホストを起動する](web03Apache/Readme.md)
  - http://localhost/
  - http://localhost:8000/
  - http://localhost:9000/

## web04NginxApache
- [Nginx のリバースプロキシ，および Apache のバーチャルホストの組合せで /site-a/ と /site-b/ を運用する](web04NginxApache/Readme.md)
- WebサーバはApacheのコンテナ，バーチャルホストを3個
  - http://localhost/site-a/    -> apache:8000へ
  - http://localhost/site-b/    -> apache:9000へ
  - http://localhost/  (上記以外) -> apache:7000へ

## web05NginxApache
- [Nginx のリバースプロキシ，および複数の Apache コンテナの組合せで /site-a/ と /site-b/ を運用する](web05NginxApache/Readme.md)
  - http://localhost/site-a/    -> apache:8000へ
  - http://localhost/site-b/    -> apache:9000へ
  - http://localhost/  (上記以外) -> apache:7000へ

## web06Nginx
- [Nginx のリバースプロキシ，および複数の Nginx コンテナの組合せで /site-a/ と /site-b/ を運用する](web06Nginx/Readme.md)
  - http://localhost/site-a/    -> nginx:8000へ
  - http://localhost/site-b/    -> nginx:9000へ
  - http://localhost/  (上記以外) -> nginx:7000へ

## web07ApachePHP
- [Apache と PHP](web07ApachePHP/Readme.md)
- php:8.2-apache
  - 特徴: Apacheが組み込まれているため，すぐにWebサーバとして利用可能．
  - 用途: シンプルなPHPアプリケーション，学習用途，LAMPスタックの構築．
  - 注意点: Apache以外のWebサーバ（例：Nginx）を使いたい場合は不向き．


## web08NginxPHP
- [Nginx と PHP](web08NginxPHP/Readme.md)
- php:8.2-fpm
  - 特徴: PHP-FPM（FastCGI Process Manager）を使用．Nginxと組み合わせるのが一般的．
  - 用途: 高速なレスポンスが求められる本番環境，Nginxとの連携．
  - 注意点: Webサーバは含まれていないため，別途Nginxコンテナが必要．


### Nginx と Apache の違い

特徴 | Nginx | Apache
---|---|---
アーキテクチャ | 非同期・イベント駆動型 | マルチスレッド/マルチプロセス型
パフォーマンス | 高速・軽量で静的コンテンツに強い | 動的コンテンツに強いが，負荷が高いと遅くなる
リバースプロキシ | 高性能なリバースプロキシとしても利用可能 | リバースプロキシ機能はあるが性能は劣る
動的コンテンツ処理 | 外部プロセス（FastCGIなど）に委任 | モジュール（mod_phpなど）で直接処理可能
モジュールの扱い | コンパイル時に組み込み | 動的に追加・削除可能
メモリ使用量 | 少ない | 多め
コミュニティとサポート | 活発で成長中 | 長年の実績があり，情報が豊富
用途の傾向 | 高トラフィックサイト，APIサーバーなど | レガシーシステム，CMS（WordPressなど）

## Django01sqlite
- [Django と SQLite](Django01sqlite/Readme.md)
- Docker+Django+Nginx+SQLite+Gunicornで環境を構築する

## Django02MySQL
- [Django と MySQL](Django02MySQL/Readme.md)
- Docker+Django+Nginx+MySQL+Gunicornで環境を構築する

## Django03API
- [Django と MySQL](Django03API/Readme.md)
- Docker+Django+Nginx+MySQL+Gunicornで環境を構築する
- このとき，Django のプロジェクトは2個動作させる
- コメント掲示板とそのAPIバージョン
- ただし，データベースを共有するので，一方のプロジェクトでデータを登録・変更するとそれが他方でもリアルタイムに反映される

## Laravel01dev
- Laravel の開発環境

## Laravel02Nginx
- Nginx, PHP, MySQL の本番環境


