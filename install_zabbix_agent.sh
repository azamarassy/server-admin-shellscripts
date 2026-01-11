#!/bin/bash

# Zabbix Agent 6.4.21 for Rocky Linux 8 自動インストールスクリプト
# 対応OS: Rocky Linux 8.10
# 対応Zabbixバージョン: 6.4.21

set -e

ZABBIX_VERSION="6.4" # 必要に応じて変数書き換え
ZABBIX_RELEASE="6.4.21" # 必要に応じて変数書き換え
OS_VERSION="8"

echo "Zabbix ${ZABBIX_RELEASE} のリポジトリを追加します"

# 公式リポジトリを追加
dnf install -y https://repo.zabbix.com/zabbix/${ZABBIX_VERSION}/rhel/${OS_VERSION}/x86_64/zabbix-release-${ZABBIX_VERSION}-1.el${OS_VERSION}.noarch.rpm

# キャッシュ更新
dnf clean all
dnf makecache

echo "Zabbix Agent をインストールします"
dnf install -y zabbix-agent

echo "設定ファイルを編集します"
# ZabbixサーバーのIPアドレス
ZBX_SERVER=""  # 対象サーバーのIPアドレスを入力

# 設定反映
sed -i "s/^Server=.*/Server=${ZBX_SERVER}/" /etc/zabbix/zabbix_agentd.conf
sed -i "s/^ServerActive=.*/ServerActive=${ZBX_SERVER}/" /etc/zabbix/zabbix_agentd.conf
sed -i "s/^Hostname=.*/Hostname=$(hostname)/" /etc/zabbix/zabbix_agentd.conf

echo "Zabbix Agent を有効化して起動します"
systemctl enable --now zabbix-agent

echo "インストール完了：Zabbix Agent は起動中です"
systemctl status zabbix-agent | grep Active
