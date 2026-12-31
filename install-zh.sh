#!/usr/bin/env bash
# pstack 中文汉化版安装脚本：把 skills / commands / agents 安装到 OpenCode 与 Orca（agentskills 标准目录）
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OPENCODE_DIR="${HOME}/.config/opencode"
AGENTS_SKILLS_DIR="${HOME}/.agents/skills"

# 1. skills：同时装到 OpenCode 与 Orca 共用的 agentskills 目录
mkdir -p "${OPENCODE_DIR}/skills" "${AGENTS_SKILLS_DIR}"
for d in "${REPO_DIR}"/skills/*/; do
  name="$(basename "${d}")"
  rm -rf "${OPENCODE_DIR}/skills/${name}" "${AGENTS_SKILLS_DIR}/${name}"
  cp -R "${d}" "${OPENCODE_DIR}/skills/${name}"
  cp -R "${d}" "${AGENTS_SKILLS_DIR}/${name}"
done

# 2. OpenCode 的 commands 与 agents（Orca 不需要）
mkdir -p "${OPENCODE_DIR}/commands" "${OPENCODE_DIR}/agents"
cp "${REPO_DIR}"/commands/*.md "${OPENCODE_DIR}/commands/"
cp "${REPO_DIR}"/agents/*.md "${OPENCODE_DIR}/agents/"

echo "已安装 pstack 中文汉化版："
echo "  skills   -> ${OPENCODE_DIR}/skills 与 ${AGENTS_SKILLS_DIR}"
echo "  commands -> ${OPENCODE_DIR}/commands"
echo "  agents   -> ${OPENCODE_DIR}/agents"
echo "重启 OpenCode / Orca 后，输入 /poteto-mode 即可使用。"
