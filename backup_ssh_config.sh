#!/bin/bash

# 保存先と日付の指定
BACKUP_BASE="/path/to/backup"
DATE=$(date +%Y%m%d)
DEST_DIR="$BACKUP_BASE/$DATE"

# ログファイルパス
LOG_FILE="/var/log/your_script.log"

# バックアップ先ディレクトリがすでに存在する場合はログだけ取って終了。
if [ -d "$DEST_DIR" ]; then
    echo "$(date '+%F %T') : SKIPPED: Backup directory already exists: $DEST_DIR" >> "$LOG_FILE"
    exit 0
fi

# バックアップ先作成
if ! mkdir -p "$DEST_DIR"; then #バックアップ先ディレクトリの作成に失敗したら以下を実行。
    echo "$(date '+%F %T') : ERROR: Failed to create directory $DEST_DIR" >> "$LOG_FILE"
    exit 1
fi

# SSH設定ファイルをコピー（隠しファイル含む、属性保持）
if cp -a /etc/ssh/. "$DEST_DIR/"; then #cpコマンドが成功するかどうかで分岐。
    touch "$DEST_DIR" #古いバックアップファイル削除処理で消されるのを防ぐためタイムスタンプを更新。
    echo "$(date '+%F %T') : SUCCESS: SSH config backed up to $DEST_DIR" >> "$LOG_FILE"
else
    echo "$(date '+%F %T') : ERROR: Failed to copy SSH config to $DEST_DIR" >> "$LOG_FILE"
    exit 2
fi
# "$(date '+%F %T'):+%F %T は表示フォーマットの指定。%F は YYYY-MM-DD（例: 2025-05-14）。%T は HH:MM:SS（例: 13:45:27）。


# 7日以上前のバックアップを削除
find "$BACKUP_BASE" -maxdepth 1 -type d -name "20*" -mtime +7 -exec rm -rf {} \;
#find:条件に当てはまるものを検索。
#-maxdepth 1:1階層分検索。
#-type d:ディレクトリを対象。
#-name "20*":20から始まるものが対象。
#-mtime +7:更新が7日以上前のものが対象。
#-exec:コマンドを実行。
#rm -rf:再帰的に強制的に削除。
#{}:検索結果に対してコマンドを実行。

