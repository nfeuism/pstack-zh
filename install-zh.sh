#!/usr/bin/env bash
# pstack 中文汉化版安装脚本：自动检测本机智能体，把技能装到对应目录
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGETS=()
OPENCODE_DIR=""
CLAUDE_DIR=""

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

# 有 Orca 时统一装到 agentskills 通用目录：Orca 会扫描所有智能体的技能目录，装多份会显示重复来源
if [ -d "${HOME}/.orca" ]; then
  TARGETS=()
  add_target "${HOME}/.agents/skills"
else
  # OpenCode
  if [ -d "${HOME}/.config/opencode" ] || [ -d "${HOME}/.opencode" ] || command -v opencode >/dev/null 2>&1; then
    OPENCODE_DIR="${HOME}/.config/opencode"
    add_target "${OPENCODE_DIR}/skills"
  fi

  # Claude Code
  if [ -d "${HOME}/.claude" ] || command -v claude >/dev/null 2>&1 || [ -d "${HOME}/.claude/skills" ]; then
    CLAUDE_DIR="${HOME}/.claude"
    add_target "${CLAUDE_DIR}/skills"
  fi

  # 其他智能体
  detect "${HOME}/.codex" codex
  detect "${HOME}/.cursor" cursor
  detect "${HOME}/.gemini" gemini
  detect "${HOME}/.copilot" copilot
  detect "${HOME}/.codeium/windsurf" windsurf
  detect "${HOME}/.qwen" qwen
  detect "${HOME}/.kimi" kimi
  detect "${HOME}/.iflow" iflow

  # 一个已知智能体都没检测到时，装到 agentskills 通用目录
  if [ "${#TARGETS[@]}" -eq 0 ]; then
    add_target "${HOME}/.agents/skills"
  fi
fi

[ -d "${HOME}/.claude" ] && CLAUDE_DIR="${HOME}/.claude"
[ -d "${HOME}/.config/opencode" ] && OPENCODE_DIR="${HOME}/.config/opencode"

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

# 安装 slash 命令（中文说明）
if [ -n "$OPENCODE_DIR" ]; then
  mkdir -p "${OPENCODE_DIR}/commands" "${OPENCODE_DIR}/agents"
  cp "${REPO_DIR}"/commands/*.md "${OPENCODE_DIR}/commands/"
  cp "${REPO_DIR}"/agents/*.md "${OPENCODE_DIR}/agents/"
  echo "commands -> ${OPENCODE_DIR}/commands"
  echo "agents   -> ${OPENCODE_DIR}/agents"
fi
if [ -n "$CLAUDE_DIR" ]; then
  mkdir -p "${CLAUDE_DIR}/commands"
  cp "${REPO_DIR}"/commands/*.md "${CLAUDE_DIR}/commands/"
  echo "commands -> ${CLAUDE_DIR}/commands"
fi

echo "安装完成。重启你的智能体后输入 /poteto-mode 即可使用。"
