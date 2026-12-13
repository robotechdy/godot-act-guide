# 07 子节点分工

## 目标

把保存计数的工作交给子节点 State，让界面读取它的值。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，点两次 **加一**。在 **Scene → Remote** 展开 Chapter，选中 State，在 Inspector 里找 `value`。

## 预期现象

画面从 0 变到 2，State 的 `value` 也是 2。

## 原理与代码

点 **加一** 后，[chapter.gd](chapter.gd) 的 `_on_add_pressed()` 按顺序做两件事。

1. 调用 `$State.increment()`。子节点的 [counter_state.gd](counter_state.gd) 给 `value` 加一。
2. 读取 `$State.value`，把新数字显示在 Result 标签里。

```text
Chapter         处理按钮点击
├── State       保存和修改 value
└── Rows        显示数字和按钮
```

## 小练习

只在 `counter_state.gd` 中把 `value += 1` 改成 `value += 2`。重新运行，点一次按钮。State 和界面应同时显示 2。

[课程目录](../../../index.md) · [下一节 · 信号通知](../08_signals/README.md)
