#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時自動安裝 Docker 並啟動網站
# 執行紀錄在 EC2 的 /var/log/cloud-init-output.log
set -euxo pipefail

# 組長的 Docker Hub 帳號名稱（不是密碼或 token）
DOCKERHUB_USER="fanzherui"

dnf install -y docker
systemctl enable --now docker

# 主機 80 對容器 8080
docker run -d --name agent-collab-site --restart unless-stopped \
  -p 80:8080 "${DOCKERHUB_USER}/agent-collab-site:latest"
