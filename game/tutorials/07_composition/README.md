# 07　怎样把第二份行为放进场景？

Unity 里可以给 GameObject 添加多个 MonoBehaviour。Godot 的一个节点只能直接挂一份脚本。本节把计数行为放到一个独立的 Node 上，看看调用方如何取得它，以及断开界面刷新后，怎样核对真实状态。

**前置知识（按需查阅）**　[00.2 相对节点路径](../../foundations/02_object_model/README.md) · [00.5 脚本类型](../../foundations/05_scripts_and_classes/README.md) · [00.6 查找节点](../../foundations/06_node_access/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/07_composition/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。确认初始值是 0。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 07 子节点分工**，用底部的 **重置本节** 重来。

## 操作

1. 点两次 **加一**，记下画面上的数字。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `root → Chapter`，选中它下面的 **State**。如果从课程目录进入，Chapter 在 `root → Main → Content` 下。
3. 在右侧 **Inspector** 展开 **Members**，读出 **Value**。这是脚本变量 `value` 在运行时的值。

## 预期现象

画面从 0 变到 2，State 的 `value` 也是 2。

| 在左侧 Remote 选中 State | 在右侧 Inspector 查看 Value |
| --- | --- |
| ![Chapter 下选中了 State，Rows 是它的同级节点](../../../docs/screenshots/07-remote.png) | ![State 的 Members 中 Value 为 2](../../../docs/screenshots/07-inspector.png) |

## 关键代码

先在 **Scene** 对照脚本挂点。State 是 Chapter 的直接子节点，可以单独在 Remote 里选中。它不用位置和旋转，所以用普通 Node 即可。

```text
Chapter  (PanelContainer)  chapter.gd
├── State (Node)           counter_state.gd
└── Rows
	├── …                  标题和提示
	├── Result             显示数值
	└── Add                发出 pressed
```

[counter_state.gd](counter_state.gd) 只暴露状态和操作，不需要知道哪一个标签正在显示它。

```gdscript
extends Node

var value := 0


func increment() -> void:
	value += 1
```

[chapter.gd](chapter.gd) 在 Chapter 就绪时连接按钮。`$State` 按节点名取得这个子节点。它已挂载上面的脚本，所以 Chapter 能直接调用 `increment()` 并读回 `value`。

```gdscript
extends PanelContainer


func _ready() -> void:
	$Rows/Add.pressed.connect(_on_add_pressed)


func _on_add_pressed() -> void:
	$State.increment()
	$Rows/Result.text = str($State.value)
```

`pressed` 发出后，Chapter 先调用 State，再把结果写入 Result。这里用节点路径表达依赖。把 State 改名或移动，就需要检查所有查找它的路径。

## 小练习与自检

点 **Stop**，只注释掉 `$Rows/Result.text = str($State.value)`。保存重跑，点两次 **加一**。画面停在 0，Remote 的 **State → Inspector → Members → Value** 已经是 2。停止后恢复这一行并保存。

如果还有别的调用者能改 State，Chapter 每次主动读值就容易漏掉更新。下一节让 State 自己发出变化通知。

[上一节 · 06 绑定回调参数](../06_script_state/README.md) · [课程目录](../../../index.md) · [下一节 · 08 信号通知](../08_signals/README.md)
