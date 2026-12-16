# 07 子节点分工

## 目标

把保存计数的工作交给子节点 State，让界面读取它的值。

**前置知识（按需查阅）**　[00.5 脚本、类与实例](../../foundations/05_scripts_and_classes/README.md) · [00.6 查找节点与保存引用](../../foundations/06_node_access/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/07_composition/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认画面显示 0 和「加一」按钮。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **07 子节点分工**。此时可点底部的 **重置本节** 重新开始。

## 操作

1. 点两次 **加一**，记下画面上的数字。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter`，选中它下面的 **State**。如果从课程目录进入，Chapter 在 `root → Main → Content` 下。
3. 在右侧 **Inspector** 展开 **Members**，读出 **Value**。这是脚本变量 `value` 在运行时的值。

## 预期现象

画面从 0 变到 2，State 的 `value` 也是 2。

| 左侧 Remote：选中 State | 右侧 Inspector：查看 Value |
| --- | --- |
| ![Chapter 下选中了 State，Rows 是它的同级节点](../../../docs/screenshots/07-remote.png) | ![State 的 Members 中 Value 为 2](../../../docs/screenshots/07-inspector.png) |

## 关键代码

**Chapter 处理点击并更新界面。** [chapter.gd](chapter.gd) 挂在 Chapter 上，`$Rows/Add` 是「加一」按钮，`$State` 是保存计数的子节点。

```gdscript
func _ready() -> void:
	$Rows/Add.pressed.connect(_on_add_pressed)

func _on_add_pressed() -> void:
	$State.increment()
	$Rows/Result.text = str($State.value)
```

`pressed.connect(_on_add_pressed)` 让按钮在点击时调用 `_on_add_pressed()`。其中第一行 `$State.increment()` 会转到 State 的脚本 [counter_state.gd](counter_state.gd)：

```gdscript
var value := 0

func increment() -> void:
	value += 1
```

**State 只负责改数字。** 第二次点击时，`increment()` 把 `value` 从 1 改成 2。函数返回后，Chapter 才执行下一行，读出 `$State.value`，用 `str()` 转成文字并写到 Result 标签上。

这两行的顺序很重要。如果先显示再加一，第二次点击后 Inspector 里的值会是 2，画面却还显示 1。

```text
Chapter         处理按钮点击
├── State       保存和修改 value
└── Rows        显示数字和按钮
```

## 小练习

点 **Stop**，只在本节的 `counter_state.gd` 中把 `value += 1` 改成 `value += 2`。保存后重新运行，点一次按钮。State 和界面应同时显示 2。

[课程目录](../../../index.md) · [下一节 · 信号通知](../08_signals/README.md)
