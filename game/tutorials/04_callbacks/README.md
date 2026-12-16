# 04 入树回调

## 目标

分清每次入树都会调用的函数和默认只调用一次的函数。

**前置知识（按需查阅）**　[00.3 场景与节点](../../foundations/03_scene_and_node/README.md) · [00.5 脚本、类与实例](../../foundations/05_scripts_and_classes/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/04_callbacks/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认画面上的两个计数都是 1。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **04 入树回调**。此时可点底部的 **重置本节** 重新开始。在 Remote 中，先展开 `root → Main → Content` 才能看到 `Chapter`。

## 操作

1. 连续点两次 **再次入树**。每点一次，分别看 `_enter_tree()` 和 `_ready()` 旁边的数字。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，选中 `Chapter → Actor`。右侧 **Inspector → Members** 会显示这两个计数器。

## 预期现象

起初两个数字都是 1。每点一次，`_enter_tree()` 的次数加 1。最后读数为 3 和 1。

| 刚启动时 | 点两次「再次入树」后 |
| --- | --- |
| ![入树和就绪各执行一次](../../../docs/screenshots/04-before.png) | ![入树执行三次，就绪仍只执行一次](../../../docs/screenshots/04-after.png) |

在 Inspector 中，`Enter Count` 对应入树次数，`Ready Count` 对应就绪次数。

![Actor 的 Inspector 显示 Enter Count 为 3，Ready Count 为 1](../../../docs/screenshots/04-inspector.png)

## 关键代码

**按钮负责让 Actor 再次入树。** [chapter.gd](chapter.gd) 在 `_ready()` 里连接按钮。每点一次 **再次入树**，就执行一次下面的函数：

```gdscript
func _on_again_pressed() -> void:
	var actor := $Actor
	remove_child(actor)
	add_child(actor)
	_show_counts()
```

`var actor := $Actor` 先记住当前节点。接下来两行把它移出再放回。最后，`_show_counts()` 读取 Actor 的两个计数并刷新画面。按钮本身没有给计数器加一。

**计数发生在 Actor 的回调里。** [actor.gd](actor.gd) 挂在 Actor 上，两个计数器都从 0 开始：

```gdscript
var enter_count := 0
var ready_count := 0

func _enter_tree() -> void:
	enter_count += 1

func _ready() -> void:
	ready_count += 1
```

第一次入树时，Godot 先调用 Actor 的 `_enter_tree()`，再调用它的 `_ready()`，所以初始读数是 1 和 1。同一个 Actor 再次入树时，`_enter_tree()` 会再执行，`_ready()` 默认不会。因此点两次后，入树次数是 `1 + 2 = 3`，就绪次数仍是 1。

## 小练习

点 **Stop**，打开本节的 `chapter.gd`。在 `_on_again_pressed()` 的 `add_child(actor)` 前加一行 `actor.request_ready()`，让它下次入树时重新就绪。保存后重新运行，点一次按钮，两个数字都应变成 2。

[课程目录](../../../index.md) · [下一节 · 释放节点](../05_queue_free/README.md)
