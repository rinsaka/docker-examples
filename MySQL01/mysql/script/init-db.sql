-- ユーザの作成とパスワードの設定は docker-compose.yml で実行済み

-- commentsDBデータベースの作成と権限付与
CREATE DATABASE IF NOT EXISTS `commentsDB`;
GRANT ALL PRIVILEGES ON `commentsDB`.* TO 'docker-user';
