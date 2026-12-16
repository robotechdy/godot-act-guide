# 08 信号通知

## 目标

让 State 用信号把新值传给界面。

**前置知识（按需查阅）**　[00.5 脚本、类与实例](../../foundations/05_scripts_and_classes/README.md) · [00.9 断点与调用栈](../../foundations/09_debugging_basics/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/08_signals/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认画面显示 0 和「加一」按钮。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **08 信号通知**。此时可点底部的 **重置本节** 重新开始。在 Remote 中，先展开 `root → Main → Content` 才能看到 `Chapter`。

## 操作

1. 点一次 **加一**，记下画面上的数字。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter`，选中 **State**。在右侧 **Inspector → Members → Value** 查看它保存的计数。

## 预期现象

画面和 State 的计数都从 0 变成 1。State 保存计数，界面负责显示。界面是怎么拿到这个 1 的？

![发出信号后，界面显示新计数 1](../../../docs/screenshots/08-signal.png)

## 关键代码

**先看谁接收信号。** [chapter.gd](chapter.gd) 在场景就绪时建立两条连接：

```gdscript
func _ready() -> void:
	$Rows/Add.pressed.connect($State.increment)
	$State.value_changed.connect(_show_value)

func _show_value(new_value: int) -> void:
	$Rows/Result.text = str(new_value)
```

- `$Rows/Add.pressed.connect($State.increment)`：点击「加一」时，按钮发出 `pressed` 信号，触发 State 的 `increment()`。
- `$State.value_changed.connect(_show_value)`：State 发出 `value_changed` 信号时，界面的 `_show_value()` 接收新值，转成文字写到 Result 标签。

`connect()` 只登记以后要调用的函数，所以这里写 `increment`，不加括号。建立连接时不会加一。

**再看新值从哪里来。** State 的脚本 [counter_state.gd](counter_state.gd) 声明了信号，并在计数变化后发出它：

```gdscript
signal value_changed(new_value: int)

var value := 0

func increment() -> void:
	value += 1
	value_changed.emit(value)
```

`signal value_changed(new_value: int)` 声明这个信号会带一个整数。第一次点击时，`value += 1` 把计数改成 1，`value_changed.emit(value)` 再把 1 传给 `_show_value(new_value)`。界面直接使用收到的 `new_value`，不用再去读 `$State.value`。

```mermaid
sequenceDiagram
    participant Button as 加一按钮
    participant State as State
    participant View as 界面
    Button->>State: pressed 触发 increment()
    State->>State: value 从 0 变成 1
    State->>View: value_changed(1) 触发 _show_value(1)
```

## 小练习

1. 点 **Stop**。打开本节的 `counter_state.gd`，在 `value_changed.emit(value)` 这一行加上 `#`，保留上一行的 `value += 1`。
2. 保存后选回本节的 `chapter.tscn`，点 **Run Current Scene**，再点一次 **加一**。按上面的步骤检查 State。

| State 仍然加了 1 | 界面没收到信号，仍显示 0 |
| --- | --- |
| ![停发信号后，State 的 Value 为 1](../../../docs/screenshots/08-inspector.png) | ![停发信号后，游戏画面仍显示 0](../../../docs/screenshots/08-no-signal.png) |

练习后去掉 `#` 并保存。重新运行，确认按钮又能更新画面。

[课程目录](../../../index.md)
