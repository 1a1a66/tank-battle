#!/usr/bin/env bash
# 一键初始化 Git 仓库、提交并推送到 GitHub
# 用法：在仓库目录下运行  bash push_to_github.sh [仓库名] [公开|私有]
set -euo pipefail

REPO_NAME="${1:-tank-battle}"
VISIBILITY="${2:-public}"   # public 或 private

# 1. 初始化仓库（若尚未初始化）
if [ ! -d .git ]; then
  git init -b main
fi

# 2. 添加并提交
git add .
git commit -m "坦克大战：纯 HTML/CSS/JS 网页游戏" || true

# 3. 在 GitHub 上创建仓库（需要已安装并登录 gh）
if command -v gh >/dev/null 2>&1; then
  gh repo create "$REPO_NAME" --"$VISIBILITY" --source=. --push
else
  echo "未检测到 gh（GitHub CLI）。请先安装并登录："
  echo "  winget install GitHub.cli"
  echo "  gh auth login"
  echo ""
  echo "然后重新运行本脚本。"
  exit 1
fi

echo "完成！仓库地址：https://github.com/$(gh api user --jq .login)/$REPO_NAME"
