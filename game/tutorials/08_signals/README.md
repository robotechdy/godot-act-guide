# 08　谁负责把 State 的新值交给界面？

把按钮直接连到 State，Chapter 怎样知道何时刷新？本节只检查一件事，沿着两条信号连接找到数据的发送者、参数和接收者。

**前置知识（按需查阅）**　[00.6 查找节点](../../foundations/06_node_access/README.md) · [00.9 断点调试](../../foundations/09_debugging_basics/README.md) · [07 子节点分工](../07_composition/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/08_signals/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。看到 0 后点一次 **加一**。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 08 信号通知**，用底部的 **重置本节** 重来。

画面应变为 1。在 **Scene → Remote** 展开 **root → Chapter**，选中 **State**，右侧 **Inspector → Members → Value** 也应为 1。从目录进入时，Chapter 在 **root → Main → Content** 下。

![State 发出信号后，界面显示 1](../../../docs/screenshots/08-signal.png)

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。`$Rows/Add` 找到按钮，`$State` 取得负责计数的节点。就绪时 Chapter 建立两条连接。

```gdscript
extends PanelContainer


func _ready() -> void:
	$Rows/Add.pressed.connect($State.increment)
	$State.value_changed.connect(_show_value)


func _show_value(new_value: int) -> void:
	$Rows/Result.text = str(new_value)
```

第一条连接把按钮的 `pressed` 直接交给 State 的 `increment`。第二条把 State 的自定义信号连到 Chapter 的 `_show_value`。传给 `connect` 的是函数本身，连接时不会执行它。

[counter_state.gd](counter_state.gd) 挂在 State 上。`signal` 声明参数，`emit` 把当前值作为参数发给已连接的接收者。

```gdscript
extends Node

signal value_changed(new_value: int)

var value := 0


func increment() -> void:
	value += 1
	value_changed.emit(value)
```

```text
Add.pressed   → State.increment()
                    └── value_changed.emit(1) → Chapter._show_value(1)
                                                        └── Result.text = "1"
```

和直接读取 `$State.value` 的写法相比，界面现在只使用信号传来的参数。State 不需要查找 Chapter 或 Result。默认同步连接下，`_show_value` 会在这次 `emit` 返回前执行。

## 小练习与自检

1. 点 **Stop**。打开本节的 `counter_state.gd`，在 `value_changed.emit(value)` 这一行加上 `#`，保留上一行的 `value += 1`。
2. 保存后选回本节的 `chapter.tscn`，点 **Run Current Scene**，再点一次 **加一**。按上面的步骤检查 State。

| State 仍然加了 1 | 界面没收到信号，仍显示 0 |
| --- | --- |
| ![停发信号后，State 的 Value 为 1](../../../docs/screenshots/08-inspector.png) | ![停发信号后，游戏画面仍显示 0](../../../docs/screenshots/08-no-signal.png) |

点 **Stop**，去掉 `#` 并保存。重新运行，确认按钮又能更新画面。

[上一节 · 07 子节点分工](../07_composition/README.md) · [课程目录](../../../index.md)
