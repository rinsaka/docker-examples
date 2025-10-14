-- ユーザの作成とパスワードの設定は docker-compose.yml で実行済み

-- djangoデータベースの作成と権限付与
CREATE DATABASE IF NOT EXISTS `django-comments`;
GRANT ALL PRIVILEGES ON `django-comments`.* TO 'docker-user';

FLUSH PRIVILEGES;
