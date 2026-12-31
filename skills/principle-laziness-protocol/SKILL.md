---
description: "重构、评估 diff 规模或想加抽象/分层/信号透传时，偏向删除与最小改动。"
name: principle-laziness-protocol
disable-model-invocation: true
---

# Laziness Protocol

- **Consolidate decisions.** Do not repeat the same choice in several places. Put it behind one source of truth and pass the result as a simple flag.
- **Minimize the diff.** Make the smallest change that solves the problem. Fewer lines beat "elegant" boilerplate.
