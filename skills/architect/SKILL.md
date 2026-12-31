---
description: "写代码前先设计类型、签名与模块结构，并在实现过程中保持把关。用于 /architect、‘架构一下’‘设计一下’，或直接动手容易锁死错误形态的复杂工作。"
name: architect
disable-model-invocation: true
---

# Architect

Before writing code, trace every system the change touches, then sketch two different shapes for it (types, signatures, module boundaries) and pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know least. Redesign instead of patching if workarounds repeat.

For a large or contested design, run the **arena** skill instead of sketching alone.
