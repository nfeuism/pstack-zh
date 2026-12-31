# pstack 简体中文版（非官方）

[pstack](https://github.com/cursor/plugins/tree/main/pstack) 0.15.51 的中文提示词版本，对应上游提交 [`af458a9`](https://github.com/cursor/plugins/tree/af458a9b16b38f5777f6961c27cd628910380dfa/pstack)。保留原技能名、playbook 文件名、工具名与原则 slug，避免破坏引用和触发。

## 安装

```bash
git clone https://github.com/nfeuism/pstack-zh.git
cd pstack-zh
./install-zh.sh
```

脚本会自动检测本机已安装的智能体，并把技能装到对应目录，包括：

- OpenCode
- Orca
- Claude Code
- Codex
- Cursor
- Gemini CLI
- GitHub Copilot
- Windsurf
- Qwen Code
- Kimi CLI
- iFlow
- 通用 `~/.agents/skills`（供其他遵循 agentskills 标准的智能体读取）

安装完成后重启智能体，输入 `/poteto-mode` 即可使用。

## 手动安装

把 `skills/` 下的目录复制到所用智能体的技能目录（如 `~/.claude/skills/`、`~/.codex/skills/`、`~/.cursor/skills/`、`~/.config/opencode/skills/`、`~/.agents/skills/` 等）；OpenCode 还可以把 `commands/*.md` 复制到 `~/.config/opencode/commands/`，把 `agents/*.md` 复制到 `~/.config/opencode/agents/`。

## 卸载

删除上述技能目录中对应的 pstack 技能文件夹即可；如果之前装过英文原版 pstack，重新运行官方安装方式即可还原。

## 许可

上游 pstack 采用 MIT 许可，本仓库保留原 `LICENSE`。
