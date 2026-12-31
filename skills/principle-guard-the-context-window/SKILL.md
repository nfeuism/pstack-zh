---
description: "上下文将满时把批量输出交给子代理，主线程只保留摘要。"
name: principle-guard-the-context-window
disable-model-invocation: true
---

# Guard the Context Window

**Why:** Context overflow degrades reasoning quality, creates compression artifacts, and halts progress.

**Pattern:**
- **Size phases and cap scope.** Limit files per phase, set turn budgets, account for mechanism costs.
