# 06 实例变量

## 目标

确认两个节点共用同一个脚本时，实例变量由谁保存。

**前置知识（按需查阅）**　[00.4 GDScript 入门](../../foundations/04_gdscript_basics/README.md) · [00.5 脚本、类与实例](../../foundations/05_scripts_and_classes/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/06_script_state/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认 A 和 B 的初始计数都是 0。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **06 实例变量**。此时可点底部的 **重置本节** 重新开始。在 Remote 中，先展开 `root → Main → Content` 才能看到 `Chapter`。

## 操作

1. 点两次 **A**，对照两个按钮的数字。再点一次 **B**，看看 A 的数字有没有变化。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter → Rows → Counters`。分别选中 A 和 B，在右侧 **Inspector → Members → Value** 查看各自的计数。

## 预期现象

点 A 后，A 显示 2，B 仍是 0。点 B 后，A 保持 2，B 变成 1。

| Remote：两个 Button 节点 | 游戏画面：各自的计数 |
| --- | --- |
| ![Counters 下的 A 和 B 是两个独立的按钮节点](../../../docs/screenshots/06-remote.png) | ![点击后 A 显示 2，B 显示 1](../../../docs/screenshots/06-buttons.png) |

## 关键代码

A 和 B 都挂了 [counter.gd](counter.gd)。先看每个按钮就绪时做了什么：

```gdscript
extends Button

var value := 0

func _ready() -> void:
	pressed.connect(_on_pressed)
	_show_count()
```

`extends Button` 表示这个脚本定义了一种按钮。`value` 是实例变量，A 和 B 各有一份，初始值都是 0。两个按钮分别执行自己的 `_ready()`，把自己的 `pressed` 信号连到自己的 `_on_pressed()`，再调用 `_show_count()` 显示初始值。

以点击 A 为例，接下来执行的是 **A 上的这两个函数**：

```gdscript
func _on_pressed() -> void:
	value += 1
	_show_count()

func _show_count() -> void:
	text = str(name, "    ·    ", value)
```

`value += 1` 只改 A 的计数。`name` 和 `text` 也属于当前按钮：前者是节点名，后者是按钮显示的文字。点第二次 A 时，`_show_count()` 把 A 的文字写成「A · 2」。B 没有收到点击，仍显示「B · 0」。

## 小练习

点 **Stop**，在本节的 `counter.gd` 中把 `var value := 0` 改成 `var value := 5`。保存后重新运行，只点一次 B。A 应显示 5，B 应显示 6。

[课程目录](../../../index.md) · [下一节 · 子节点分工](../07_composition/README.md)
