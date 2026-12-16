# 04　对象池复用时，哪些初始化会重跑？

`_ready()` 适合一次性初始化。要在每次重新挂载时恢复状态，应该把逻辑放在哪里？本节保留同一个 Actor，只改变它是否在运行树中。

**前置知识（按需查阅）**　[00.4 就绪顺序](../../foundations/04_gdscript_basics/README.md) · [03 移出与放回](../03_detach/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/04_callbacks/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。确认两个计数都是 1。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 04 入树回调**，用底部的 **重置本节** 重来。

## 操作

1. 连续点两次 **再次入树**。每点一次，分别看 `_enter_tree()` 和 `_ready()` 旁边的数字。
2. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，选中 `root → Chapter → Actor`（从目录运行时，先展开 `root → Main → Content`）。右侧 **Inspector → Members** 会显示这两个计数器。

## 预期现象

起初两个数字都是 1。每点一次，`_enter_tree()` 的次数加 1。最后读数为 3 和 1。

| 刚启动时 | 点两次「再次入树」后 |
| --- | --- |
| ![入树和就绪各执行一次](../../../docs/screenshots/04-before.png) | ![入树执行三次，就绪仍只执行一次](../../../docs/screenshots/04-after.png) |

在 Inspector 中，`Enter Count` 对应入树次数，`Ready Count` 对应就绪次数。

![Actor 的 Inspector 显示 Enter Count 为 3，Ready Count 为 1](../../../docs/screenshots/04-inspector.png)

## 关键代码

[actor.gd](actor.gd) 挂在 Actor 上。这里记录的是引擎实际调用的次数。

```gdscript
extends Node3D

var enter_count := 0
var ready_count := 0


func _enter_tree() -> void:
	enter_count += 1


func _ready() -> void:
	ready_count += 1
```

[chapter.gd](chapter.gd) 挂在 Chapter 上。Chapter 就绪时，Actor 已经执行了首次就绪回调。Chapter 把按钮的 `pressed` 信号连到 `_on_again_pressed`，点击时立即把同一个对象移出再挂回。

```gdscript
func _ready() -> void:
	$Rows/Again.pressed.connect(_on_again_pressed)
	_show_counts()


func _on_again_pressed() -> void:
	var actor := $Actor
	remove_child(actor)
	add_child(actor)
	_show_counts()
```

`$Actor` 从 Chapter 查找子节点。先取引用才能在路径失效后重新挂载。`_show_counts()` 只读回 Actor 的计数。

| 时刻 | `_enter_tree()` 累计 | `_ready()` 累计 |
| --- | --- | --- |
| 首次挂载 | 1 | 1 |
| 第一次放回 | 2 | 1 |
| 第二次放回 | 3 | 1 |

如果只切换 `visible`，Actor 并没有离树，上面两个回调都不会因此重跑。按实际入树、离树管理的逻辑，可以配对放入 `_enter_tree()` 与 `_exit_tree()`。

## 小练习与自检

点 **Stop**。在 `add_child(actor)` 前加 `actor.request_ready()`，保存重跑。只点一次，两个数都应为 2。`request_ready()` 请求该节点在**下次入树时**再就绪一次，不会立刻调用回调，也不会替子节点递归申请。停止后删除新增行并保存。

[Godot 的 request_ready() 说明](https://docs.godotengine.org/en/stable/classes/class_node.html#class-node-method-request-ready)

[上一节 · 03 移出与放回](../03_detach/README.md) · [课程目录](../../../index.md) · [下一节 · 05 释放节点](../05_queue_free/README.md)
