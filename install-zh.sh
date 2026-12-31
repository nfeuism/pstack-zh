#!/usr/bin/env bash
# pstack 中文汉化版安装脚本：自动检测本机智能体，把技能装到对应目录
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGETS=()
OPENCODE_DIR=""

add_target() {
  local dir="$1" t
  for t in "${TARGETS[@]:-}"; do
    if [ "$t" = "$dir" ]; then
      return 0
    fi
  done
  TARGETS+=("$dir")
}

detect() {
  local dir="$1" bin="$2"
  if [ -d "$dir" ] || command -v "$bin" >/dev/null 2>&1 || [ -d "${dir}/skills" ]; then
    add_target "${dir}/skills"
  fi
}

# OpenCode（额外安装 commands 与 agents）
if [ -d "${HOME}/.config/opencode" ] || [ -d "${HOME}/.opencode" ] || command -v opencode >/dev/null 2>&1; then
  OPENCODE_DIR="${HOME}/.config/opencode"
fi

# 各智能体的全局配置目录
detect "${HOME}/.claude" claude
detect "${HOME}/.codex" codex
detect "${HOME}/.cursor" cursor
detect "${HOME}/.gemini" gemini
detect "${HOME}/.copilot" copilot
detect "${HOME}/.codeium/windsurf" windsurf
detect "${HOME}/.qwen" qwen
detect "${HOME}/.kimi" kimi
detect "${HOME}/.iflow" iflow

# agentskills 通用目录：Orca、Codex、Amp 等遵循该标准的智能体都会读取
add_target "${HOME}/.agents/skills"

# 安装 skills
for dir in "${TARGETS[@]}"; do
  mkdir -p "$dir"
  for d in "${REPO_DIR}"/skills/*/; do
    name="$(basename "$d")"
    rm -rf "${dir}/${name}"
    cp -R "$d" "${dir}/${name}"
  done
  echo "skills -> ${dir}"
done

# 安装 OpenCode 专用的 commands 与 agents
if [ -n "$OPENCODE_DIR" ]; then
  mkdir -p "${OPENCODE_DIR}/commands" "${OPENCODE_DIR}/agents"
  cp "${REPO_DIR}"/commands/*.md "${OPENCODE_DIR}/commands/"
  cp "${REPO_DIR}"/agents/*.md "${OPENCODE_DIR}/agents/"
  echo "commands -> ${OPENCODE_DIR}/commands"
  echo "agents   -> ${OPENCODE_DIR}/agents"
fi

echo "安装完成。重启你的智能体后输入 /poteto-mode 即可使用。"
