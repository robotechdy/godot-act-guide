# 08 信号通知

## 目标

让 State 用信号把新值传给界面。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，点一次 **加一**。对照[上一节的脚本](../07_composition/chapter.gd)，找出界面从哪里得到新值。

## 预期现象

数字仍从 0 变成 1。这次界面直接接收新值，省去了上节读取 `$State.value` 的步骤。

## 原理与代码

[chapter.gd](chapter.gd) 的 `_ready()` 里有两行连接。第一行让按钮触发 `$State.increment()`。第二行让界面的 `_show_value()` 接收 State 发出的 `value_changed` 信号。

在 [counter_state.gd](counter_state.gd) 中，`increment()` 先给 `value` 加一，再用 `value_changed.emit(value)` 把新值传给 `_show_value(new_value)`。

```mermaid
sequenceDiagram
    participant Button as 加一按钮
    participant State as State
    participant View as 界面
    Button->>State: pressed
    State->>State: increment()
    State->>View: value_changed(value)
```

## 小练习

在 `value_changed.emit(value)` 行首加 `#`。重新运行，点一次按钮。Remote 中 State 的 `value` 应为 1，界面仍显示 0。

[课程目录](../../../index.md)
