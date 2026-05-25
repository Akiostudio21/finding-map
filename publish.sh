#!/usr/bin/env bash
# ============================================================
# 找人地图 FAQ 一键发布脚本
# 1. 从企微表格拉数据 → 重新生成 找人地图FAQ.html
# 2. 复制到 site/index.html
# 3. git commit + git push 触发 GitHub Pages 自动部署
# ============================================================
set -euo pipefail

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
TOOLS_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"
ROOT_DIR="$( cd "$TOOLS_DIR/.." && pwd )"

echo "==========================================="
echo "  找人地图 FAQ - 一键发布"
echo "==========================================="

# Step 1: 同步企微表格数据
echo ""
echo "[1/3] 同步企微表格数据 → 找人地图FAQ.html"
cd "$TOOLS_DIR"
python3 sync.py

# Step 2: 拷贝到 site/index.html
echo ""
echo "[2/3] 拷贝到 site/index.html"
cp "$ROOT_DIR/找人地图FAQ.html" "$SCRIPT_DIR/index.html"
echo "      ✓ 已更新 index.html"

# Step 3: Git commit + push
echo ""
echo "[3/3] Git commit + push"
cd "$SCRIPT_DIR"

if [ -z "$(git status --porcelain)" ]; then
  echo "      → 无变更，跳过 commit"
else
  git add -A
  git commit -m "update: $(date '+%Y-%m-%d %H:%M')"
  echo "      ✓ commit 完成"
fi

# 推送（如果还没配置 remote 会失败，提示用户）
if git remote -v | grep -q origin; then
  git push origin main
  echo "      ✓ push 成功"
  echo ""
  echo "🎉 发布完成！GitHub Pages 通常 1 分钟内更新。"
else
  echo ""
  echo "⚠️  尚未配置 git remote，请先按 README 完成首次部署"
fi
