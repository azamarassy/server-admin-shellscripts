#!/bin/bash

# 対象サービス一覧（必要に応じて追加・削除）
SERVICES=("sshd" "zabbix-agent")

LOGFILE="/var/log/restart_services.log"
DATE=$(date '+%F %T')

echo "$DATE : Starting service restart..." >> "$LOGFILE"

for SERVICE in "${SERVICES[@]}"; do
    echo "$DATE : Restarting $SERVICE..." >> "$LOGFILE"
    if systemctl restart "$SERVICE"; then
        echo "$DATE : SUCCESS: $SERVICE restarted" >> "$LOGFILE"
    else
        echo "$DATE : ERROR: Failed to restart $SERVICE" >> "$LOGFILE"
    fi
done

echo "$DATE : All services processed." >> "$LOGFILE"

# 対象サービスを複数指定して再起動（例：httpd, sshd, php-fpm, zabbix-agent）
# 1つのスクリプトでまとめて処理
# 処理ログを /var/log/restart_services.log に記録
# cronで毎日自動実行
# sudo crontab -e
# 0 4 * * * /usr/local/bin/restart_services.sh