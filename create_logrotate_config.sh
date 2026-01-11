#!/bin/bash

# --- 設定項目（環境に合わせて変更してください） ---
TARGET_LOG="/var/log/your_script.log"
CONF_FILE="/etc/logrotate.d/backup_ssh_config"
# ----------------------------------------------

BACKUP_FILE="${CONF_FILE}.bak.$(date +%Y%m%d_%H%M%S)"

# 既存ファイルがある場合はバックアップ
if [ -f "$CONF_FILE" ]; then
    sudo cp "$CONF_FILE" "$BACKUP_FILE"
    echo "既存の設定ファイルをバックアップしました: $BACKUP_FILE"
fi

# 設定ファイルを上書き作成
cat << EOF | sudo tee "$CONF_FILE" > /dev/null
# $(basename "$TARGET_LOG") のローテート設定
$TARGET_LOG {
    weekly
    rotate 7
    compress
    missingok
    notifempty
    create 0600 root root
}
EOF

echo "ログローテート設定ファイルを作成/更新しました: $CONF_FILE"
