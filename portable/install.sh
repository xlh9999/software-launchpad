#!/usr/bin/env bash
# 把「软件启动台」的 6 个技能安装到各客户端的技能目录
# 用法：bash install.sh              安装到默认目录
#      bash install.sh /自定义/目录   只安装到指定目录

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [ ! -d "$SRC" ]; then
  echo "找不到 skills 目录：$SRC" >&2
  exit 1
fi

# 这 6 个名字是本套包独占的。安装前先删掉目标里的同名旧版本，避免改名或删减后
# 残留旧文件、两个版本同时被命中。不能整目录镜像 —— 目标目录里还有用户自己的其他技能。
SKILL_NAMES=(
  app-idea-to-plan
  dev-environment-setup
  dev-iterate
  launchpad-router
  project-scaffold
  ship-and-share
)

if [ $# -gt 0 ]; then
  TARGETS=("$@")
else
  TARGETS=(
    "$HOME/.agents/skills"
    "$HOME/.codex/skills"
    "$HOME/.qoder-cn/skills"
  )
  # Qoder CN IDE（通义灵码）使用 .lingma，国际版使用 .qoder
  [ -d "$HOME/.lingma" ] && TARGETS+=("$HOME/.lingma/skills")
  [ -d "$HOME/.qoder" ] && TARGETS+=("$HOME/.qoder/skills")
fi

for t in "${TARGETS[@]}"; do
  mkdir -p "$t"
  for s in "${SKILL_NAMES[@]}"; do
    rm -rf "${t:?}/$s"
  done
  cp -R "$SRC"/* "$t"/
  echo "已安装 -> $t"
done

echo
echo "完成。重启客户端后生效。"
echo "自动触发：直接说「我想做个东西」"
echo "手动调用：/launchpad-router"
