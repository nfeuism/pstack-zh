# pstack 简体中文汉化版（非官方）

[pstack](https://github.com/cursor/plugins/tree/main/pstack) 0.15.51 的中文提示词版本，对应上游提交 [`af458a9`](https://github.com/cursor/plugins/tree/af458a9b16b38f5777f6961c27cd628910380dfa/pstack)。仅汉化核心提示词文本，保留原技能名、playbook 文件名、工具名与原则 slug，避免破坏引用和触发。

## 汉化范围

- `skills/poteto-mode/SKILL.md`：完整中文翻译（英文原文保留为 `SKILL.en.md`）
- `skills/poteto-mode/worker.md`：完整中文翻译（英文原文保留为 `worker.en.md`）
- `agents/poteto-agent.md`：增加中文安装说明
- `commands/*.md`：中文引导语
- 其余技能、playbooks、原则叶子技能暂时保留英文原文（与 pstack 0.15.51 一致）

## 安装（OpenCode + Orca）

```bash
git clone https://github.com/nfeuism/pstack-zh.git
cd pstack-zh
./install-zh.sh
```

脚本会安装到：

- `~/.config/opencode/skills/` 与 `~/.config/opencode/commands/`、`~/.config/opencode/agents/`（OpenCode）
- `~/.agents/skills/`（Orca 及遵循 agentskills 标准的代理）

重启 OpenCode / Orca 后，输入 `/poteto-mode` 即可使用。中文版 `SKILL.md` 里保留了英文触发语句（如 `Read <path>/worker.md before anything else.`）和英文技能名，属于有意保留。

## 手动安装

把 `skills/` 下的目录复制到 `~/.config/opencode/skills/` 和 `~/.agents/skills/`；把 `commands/*.md` 复制到 `~/.config/opencode/commands/`；把 `agents/*.md` 复制到 `~/.config/opencode/agents/`。

## 卸载

删除上述目录中对应文件即可；如果之前装过英文原版 pstack，重新运行官方安装方式即可还原。

## 许可

上游 pstack 采用 MIT 许可，本仓库保留原 `LICENSE`。
