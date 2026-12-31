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
- 通用 `~/.agents/skills`（没有检测到上述智能体时自动回退使用）

安装完成后重启智能体，输入 `/poteto-mode` 即可使用。

## 用法

安装后重启智能体，在输入框输入 `/` 即可看到中文说明的命令列表。最常用的几个：

| 命令 | 作用 |
| --- | --- |
| `/poteto-mode` | 开启严谨工作模式：先理解目标，再拆解、实现并验证 |
| `/poteto-help` | 询问 pstack 怎么用、该选哪个技能 |
| `/setup-pstack` | 配置各角色使用的模型与推理预算 |
| `/in-your-own-words` | 让 AI 复述你的需求，确认理解一致 |
| `/reframe` | 把大白话需求改写成专业术语 |
| `/no-prose` | 清理冗长规则文本，减少 token 消耗 |
| `/create-verification-skill` | 为项目建立自动验收技能 |
| `/maintain-verification-skill` | 维护和更新验收流程 |

在对话里直接写出命令名并附上你的需求即可，例如：

```
/poteto-mode 帮我修复登录页偶尔白屏的问题
/reframe 我想让这个接口快一点，别老卡
```

其他命令说明见下表。

### 全部命令

| 命令 | 说明 |
| --- | --- |
| `/architect` | 写代码前先设计类型、签名与模块结构，并在实现过程中保持把关。用于 /architect、‘架构一下’‘设计一下’，或直接动手容易锁死错误形态的复杂工作。 |
| `/arena` | 同一任务并行派生多个候选方案，选一个作为基础并移植其余方案的优点。用于 /arena、‘比一比’，或单次尝试容易锁死方向的复杂产物。 |
| `/automate-me` | 把用户的工作习惯与偏好沉淀为个人 -mode 技能。用于‘自动化我’、创建或更新个人风格技能。 |
| `/benchmark-checklist` | 在报告或依据性能数据行动前，审查度量是否可靠：限制因素、调参、误差、可重复性、相关性，以及工作是否真的发生。 |
| `/blast-radius` | 发布前评估改动在 diff 之外可能破坏什么，并用真实运行证明安全性。用于‘影响范围’、评审不放心的小改动。 |
| `/bro` | 用大白话复述上一条消息，不用术语。 |
| `/correct` | 找出智能体在本仓库反复犯的错误，并让错误不可能再发生（优先架构、类型、带修复提示的 lint、测试，最后文档）。用于 /correct。 |
| `/create-formal-verification-skill` | 为项目生成形式化验证技能，适用于并发、重试、状态机、解析器、不安全代码等测试覆盖不足的高风险代码。用于 /create-formal-verification-skill 或‘证明这个不变量’。 |
| `/create-verification-skill` | 为项目生成验收技能，像真实用户一样驱动 UI/CLI/服务行为。用于 /create-verification-skill 或‘给这个仓库做控制技能’。 |
| `/figure-it-out` | 没有更窄的 playbook 适配时，设计可审计的工作流程：大型迁移、多部分复杂改动或需要人审阅的长时间工作。用于 /figure-it-out。 |
| `/how` | 解释‘X 是怎么工作的’、代码走读、模块归属与分层问题。用于 /how；问设计动机用 why。 |
| `/in-your-own-words` | 让 AI 用自己的话复述你的目标与要解决的问题。用于 /in-your-own-words。 |
| `/interrogate` | 对抗式/多模型评审，挑刺找盲点，只保留经过运行证实的问题。用于 /interrogate、‘挑毛病’。 |
| `/ketchup` | 用大白话和小图示补齐自上次发言以来本会话发生的变化，并列出所有等你决定的事项。用于 /ketchup。 |
| `/ketchup-video` | 像 /ketchup 一样汇报进展，但用带字幕的短视频呈现。用于 /ketchup-video。 |
| `/maintain-formal-verification-skill` | 代码变化后让形式化验证与代码重新对齐，更新模型、验证框架或属性并重跑。用于 /maintain-formal-verification-skill。 |
| `/maintain-verification-skill` | 定期审计并维护项目的验收技能与功能地图，最多提交一个经过证实的修正 PR。用于 /maintain-verification-skill。 |
| `/make-bot-ui` | 构建可通过 webhook 唤醒 Grok Bot 的自定义 UI（页面、看板、按钮），含 Tailscale 暴露。用于 /make-bot-ui。 |
| `/no-comments` | 派出 Comment Sicko 清理注释，修复被采纳的问题，并为声称的约束提供结构化替代。 |
| `/no-prose` | 清理面向智能体的冗长规则文本，把可执行规则换成代码、类型、lint 和测试，减少 token 消耗。用于 /no-prose。 |
| `/poteto-help` | 介绍 pstack 用法、/poteto-mode，以及如何按任务选择技能、playbook 或原则。输入 /poteto-help 加问题即可。 |
| `/poteto-mode` | 开启 poteto 严谨工作模式：简洁而详尽的回复、有意识地派生代理、去 AI 腔文案、简单代码和经过验证的工作。用于 /poteto-mode。 |
| `/principle-attack-the-premise` | 两个以上共享同一前提的修复都卡在同一关卡时使用。写下前提并直接验证，再写新修复。 |
| `/principle-boundary-discipline` | 接入校验、错误处理或框架适配器时使用。守卫放在系统边界，信任内部类型，业务逻辑保持纯函数。 |
| `/principle-build-the-lever` | 任何非平凡工作都构建能完成或证明它的工具（codemod、脚本、生成器、技能），而不是纯手工。 |
| `/principle-encode-lessons-in-structure` | 第二次写同一条指令或发现反复纠正时，把规则编码成 lint、元数据标记、运行时检查或脚本。 |
| `/principle-exhaust-the-design-space` | 面对没有先例的新交互或架构决策时，先做 2-3 个竞争原型并比较再定。 |
| `/principle-experience-first` | 产品、UX 或功能范围取舍时，优先用户愉悦而不是实现方便。 |
| `/principle-explain-the-number` | 测量前以及相信、报告或依据任何测得数字前，先找出限制因素并排除测错对象。 |
| `/principle-fix-root-causes` | 调试时把每个症状追溯到第一次出错处并在那里修复；守卫只处理合法状态时才算修复。 |
| `/principle-foundational-thinking` | 写逻辑前先定核心类型与数据结构、脚手架与功能的顺序、并发参与者共享什么。 |
| `/principle-guard-the-context-window` | 上下文将满时把批量输出交给子代理，主线程只保留摘要。 |
| `/principle-laziness-protocol` | 重构、评估 diff 规模或想加抽象/分层/信号透传时，偏向删除与最小改动。 |
| `/principle-make-operations-idempotent` | 设计会在崩溃、重启、重试中运行的命令、生命周期步骤或处理循环时，收敛到同一最终状态。 |
| `/principle-migrate-callers-then-delete-legacy-apis` | 引入新内部 API 时，在同一次改动中迁移所有调用者并删除旧 API。 |
| `/principle-minimize-reader-load` | 评审难以追踪的代码时，数清层数与隐藏状态，折叠单调用者包装，缩小可变作用域。 |
| `/principle-model-the-domain` | 编写有状态逻辑，或代码分支多、多文件重复形态假设时，把领域编码进结构。 |
| `/principle-never-block-on-the-human` | 面对可逆工作想开口问‘要不要做 X’时使用，直接做并说明选择。 |
| `/principle-outcome-oriented-execution` | 有明确阶段边界的重写与迁移，向目标架构收敛，不保留一次性兼容代码。 |
| `/principle-prove-it-works` | 任务完成后、宣布完成前，针对真实产物验证，而不是代理指标或‘能编译’。 |
| `/principle-redesign-from-first-principles` | 把新需求整合进既有设计时，假设它从第一天就是基础设计的一部分来重设计。 |
| `/principle-separate-before-serializing-shared-state` | 并发参与者可能写同一文件、分支、键或状态对象时，先消除共享，再谈序列化。 |
| `/principle-sequence-verifiable-units` | 多步骤工作及提交/PR 堆叠方式：拆成可验证小单元，逐个验证后再进行下一个。 |
| `/principle-subtract-before-you-add` | 计划新增、重构或重写时，先删除死代码、冗余校验与占位引用，再在简化基础上构建。 |
| `/principle-test-behavior-not-implementation` | 编写或修改测试时断言用户可观察的行为，行为破坏则失败，仅内部实现变化仍通过。 |
| `/principle-type-system-discipline` | 设计类型、评审签名或编写静态类型代码时，让非法状态无法表示，边界解析外部数据。 |
| `/recall` | 从聊天历史、当前状态和共享记录重建最近的工作上下文，给出当前状态简报。用于‘回忆一下 X’‘我做到哪了’。 |
| `/reflect` | 从当前对话记录中提炼可长期保留的经验，并落到对现有技能的具体修改。用于 reflect。 |
| `/reframe` | 把你的大白话换成专业术语，并借用相邻领域成熟的表达重写描述。用于 /reframe。 |
| `/setup-pstack` | 配置 pstack 各角色使用的模型与推理预算，自动检测可用模型并写入规则。用于 /setup-pstack。 |
| `/sharpen` | 让任务更深入而不是更大，然后重写提示词。用于 /sharpen。 |
| `/show-me-your-work` | 为长时间或无人值守工作保留可审阅的决策日志（TSV，每行一条决策）。用于 /show-me-your-work。 |
| `/statechart` | 用 TLC 检查 TLA+ 模型或用 Lean 4 检查证明，并画成 Mermaid 图。用于 /statechart。 |
| `/swarm` | 并行派生 N 个工作者，等待回收并汇总为一份报告。用于 /swarm、并行排查或探索。 |
| `/tdd` | 仅在用户明确要求 TDD、失败测试或回归测试，或该 bug 有明显廉价的本地测试路径时使用。 |
| `/teach` | 把一个主题讲得让普通人真正听懂，结合 how 与 why 技能的发现。用于‘教教我’。 |
| `/technical-writing` | 分层技术写作规范（Diátaxis 结构、Google 开发者文案、STE 指令规则、简明英语）。用于 /technical-writing 或文档、PR 描述、提交信息。 |
| `/typescript-best-practices` | TypeScript 最佳实践，读写 .ts 或 .tsx 文件时使用。 |
| `/unslop` | 去掉任何写作中的 AI 腔。 |
| `/why` | 解释‘为什么这样设计’‘为什么选 Y’、设计动机、回归与复盘，给出有引用的说明。用于 /why；运行时行为用 how。 |

## 手动安装

把 `skills/` 下的目录复制到所用智能体的技能目录（如 `~/.claude/skills/`、`~/.codex/skills/`、`~/.cursor/skills/`、`~/.config/opencode/skills/`、`~/.agents/skills/` 等）；OpenCode 还可以把 `commands/*.md` 复制到 `~/.config/opencode/commands/`，把 `agents/*.md` 复制到 `~/.config/opencode/agents/`。

## 卸载

删除上述技能目录中对应的 pstack 技能文件夹即可；如果之前装过英文原版 pstack，重新运行官方安装方式即可还原。

## 许可

上游 pstack 采用 MIT 许可，本仓库保留原 `LICENSE`。
