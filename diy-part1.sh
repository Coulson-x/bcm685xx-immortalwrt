#!/bin/bash
#
# BCM6856 (TEWA-1108V) DIY script part 1（feeds update 之前运行，cwd = openwrt 根目录）
#
# bcm685xx-packages feed 已在 feeds.conf.default 中声明（src-git bcm685xx），
# 无需额外 clone。本脚本只做最小准备。

set -o pipefail

echo "=========================================="
echo "BCM6856 DIY part1"
echo "=========================================="

# 确认 bcm685xx feed 已声明
if ! grep -q 'bcm685xx' feeds.conf.default; then
  echo "::error::feeds.conf.default 缺少 bcm685xx feed 声明"
  exit 1
fi
echo "✅ bcm685xx feed 已声明: $(grep 'bcm685xx' feeds.conf.default)"

echo "=========================================="
echo "diy-part1.sh 完成"
echo "=========================================="
