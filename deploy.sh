#!/bin/bash
set -e

export PATH="/home/baltop/.fly/bin:$PATH"

echo "=== VLog Fly.io 배포 스크립트 ==="
echo ""

# 1. 로그인 확인
echo "[1/4] Fly.io 로그인 확인..."
if ! fly auth whoami > /dev/null 2>&1; then
    echo "Fly.io 로그인이 필요합니다."
    fly auth login
fi
echo "✓ 로그인 완료: $(fly auth whoami)"
echo ""

# 2. 앱 생성
echo "[2/4] Fly.io 앱 생성..."
fly apps create vlog-ppe --org personal 2>/dev/null || echo "앱이 이미 존재하거나 생성됨"
echo ""

# 3. 볼륨 생성 (SQLite + 이미지 저장용)
echo "[3/4] 스토리지 볼륨 생성..."
fly volumes create vlog_storage --region nrt --size 1 --yes 2>/dev/null || echo "볼륨이 이미 존재함"
echo ""

# 4. 시크릿 설정 및 배포
echo "[4/4] 배포 중..."
if [ -f config/master.key ]; then
    fly secrets set RAILS_MASTER_KEY=$(cat config/master.key) --stage
fi
fly deploy
echo ""

echo "=== 배포 완료! ==="
fly status
echo ""
echo "앱 URL: https://vlog-ppe.fly.dev"
