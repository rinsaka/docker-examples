# MySQL

## 概要
- MySQL Server
- 日本語対応

## 設定
### .env
- .env.example を .env としてコピーする
- CPU のアーキテクチャ (Intel or Arm) によって .env を書き換える
- 管理者 (root) と ユーザ (docker-user) のパスワードを設定する
### secipt/init-db.sql
- 作成するデータベースを指定する
- `CREATE DATABASE` と `GRANT` の2行を増やせば，複数のデータベースを作成できる

### sql/*.sql
- SQLのサンプル
  - 01-show.sql : データベースの一覧を表示する
  - 02-create.sql : comments テーブルを生成する
  - 03-showtables.sql : テーブルの一覧を表示する
  - 04-desc.sql : テーブルの定義を表示する
  - 05-insert.sql : サンプルデータを投入する
  - 06-select.sql : すべてのデータを表示する
  - 07-select.sql : 検索結果を表示する

## 起動
- 初回は起動に時間が必要

```
docker compose up -d
```

```
docker container ls
```

- 接続

```
% docker exec -it mysql9 /bin/bash
bash-5.1#
```

- root ユーザで接続
  - パスワードは .env に記載
```
bash-5.1# mysql -u root -p
Enter password:
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 9.4.0 MySQL Community Server - GPL

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| commentsDB         |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
5 rows in set (0.002 sec)

mysql> exit
Bye
bash-5.1#
```

- docker-user で接続する
  - パスワードは .env に記載
  - docker-user ではアクセス権限のあるデータベースが管理者よりも少ないことに注意する

```
bash-5.1# mysql -u docker-user -p
Enter password:
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 10
Server version: 9.4.0 MySQL Community Server - GPL

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| commentsDB         |
| information_schema |
| performance_schema |
+--------------------+
3 rows in set (0.001 sec)

mysql> exit
Bye
bash-5.1#
```


- SQL の確認

```
bash-5.1# ls
afs  boot  docker-entrypoint-initdb.d  home  lib64  mnt  proc  run   sql  sys  usr
bin  dev   etc                         lib   media  opt  root  sbin  srv  tmp  var
bash-5.1# cd sql
bash-5.1# ls
01-show.sql        04-desc.sql    07-select.sql
02-create.sql      05-insert.sql
03-showtables.sql  06-select.sql
bash-5.1#
```

- SQL を実行する

```
bash-5.1# mysql -u docker-user -p < 01-show.sql
Enter password:
Database
commentsDB
information_schema
performance_schema
bash-5.1#
```

- table の作成

```
bash-5.1# mysql -u docker-user -p < 02-create.sql
Enter password:
bash-5.1#
```

- テーブル一覧の確認

```
bash-5.1# mysql -u docker-user -p < 03-showtables.sql
Enter password:
Tables_in_commentsDB
comments
bash-5.1#
```

- テーブル定義の確認
```
bash-5.1# mysql -u docker-user -p < 04-desc.sql
Enter password:
Field   Type    Null    Key     Default Extra
id      int unsigned    NO      PRI     NULL    auto_increment
title   varchar(20)     YES             NULL
body    varchar(140)    YES             NULL
bash-5.1#
```

- データの投入

```
bash-5.1# mysql -u docker-user -p < 05-insert.sql
Enter password:
bash-5.1#
```

- データの一覧表示

```
bash-5.1# mysql -u docker-user -p < 06-select.sql
Enter password:
id      title   body
1       今日の天気      今日の天気は雨です
2       明日の天気      明日の天気も雨でしょう
3       明日の天気      明日の天気も晴れでしょう
4       今日の天気      今日の天気は晴れです
bash-5.1#
```

- 「晴れ」で検索

```
bash-5.1# mysql -u docker-user -p < 07-select.sql
Enter password:
id      title   body
3       明日の天気      明日の天気も晴れでしょう
4       今日の天気      今日の天気は晴れです
bash-5.1#
```

- Mac から直接 MySQL にログイン

```
% docker exec -it mysql9 mysql -u docker-user -p
Enter password:
```

- Mac に mysql をインストールすると mysql コマンドが利用できるようになる

```
% brew install mysql
```

- mysql コマンドで接続する
  - ポート番号 3306 は docker-compose.yml で定義されていることに注意
```
% mysql -h 127.0.0.1 -P 3306 -u docker-user -p
Enter password:
```

- ローカルの sql を実行する

```
% mysql -h 127.0.0.1 -P 3306 -u docker-user -p < ./mysql/sql/07-select.sql
Enter password:
id      title   body
3       明日の天気      明日の天気も晴れでしょう
4       今日の天気      今日の天気は晴れです
%
```


## サーバの終了
```
% docker container ls
% docker compose down
```

## もう一度起動する
```
% docker compose up -d
```

## volume は削除されていないのでデータは残る

```
% mysql -h 127.0.0.1 -P 3306 -u docker-user -p < ./mysql/sql/07-select.sql
Enter password:
id      title   body
3       明日の天気      明日の天気も晴れでしょう
4       今日の天気      今日の天気は晴れです
```


```
% docker compose down
% docker volume ls
DRIVER    VOLUME NAME
local     mysql01_mysqlvolume
%
```


- 何度かビルドするとキャッシュが大きくなる


```
% docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          29        12        17.82GB   11.37GB (63%)
Containers      12        0         12.15MB   12.15MB (100%)
Local Volumes   7         6         515.3MB   199.5MB (38%)
Build Cache     193       0         3.414GB   3.414GB
```

```
% docker builder prune
WARNING! This will remove all dangling build cache. Are you sure you want to continue? [y/N] y
```

```
% docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          29        12        17.82GB   11.37GB (63%)
Containers      12        0         12.15MB   12.15MB (100%)
Local Volumes   7         6         515.3MB   199.5MB (38%)
Build Cache     127       0         0B        0B
```
