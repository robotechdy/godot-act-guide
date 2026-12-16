# 03 移出与放回

## 目标

判断把节点移出场景树后，能否再用同一个实例。

**前置知识（按需查阅）**　[00.2 对象模型](../../foundations/02_object_model/README.md) · [00.6 查找节点与保存引用](../../foundations/06_node_access/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/03_detach/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认画面显示「树内」和一个 ID。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **03 移出与放回**。此时可点底部的 **重置本节** 重新开始。

## 操作

1. 记下画面上的 ID。保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter`，找到 Actor。直接运行时，Chapter 在 `root` 下；从目录进入时，它在 `root → Main → Content` 下。
2. 回到游戏点 **移出**。看一眼 ID，再看 Remote 里还有没有 Actor。
3. 点 **放回**，再次对照 ID 和节点树。不要在两次点击之间重置本节。

## 预期现象

位置从「树内」变成「树外」，再回到「树内」。三次显示的 ID 相同。

| 刚启动时 | 点「移出」后 |
| --- | --- |
| ![树内的 Actor 和移出按钮](../../../docs/screenshots/03-in.png) | ![树外的 Actor 仍显示相同的 ID，按钮变为放回](../../../docs/screenshots/03-out.png) |
| ![Remote 中 Chapter 下有 Actor 和 Rows](../../../docs/screenshots/03-attached.png) | ![Remote 中 Chapter 下只剩 Rows](../../../docs/screenshots/03-detached.png) |

Remote 只显示树内节点。Actor 从这里消失，并不代表它已经被释放。

## 关键代码

[chapter.gd](chapter.gd) 先保存 Actor 的引用，再把按钮的 `pressed` 信号连到处理函数：

```gdscript
@onready var actor: Node = $Actor

func _ready() -> void:
	$Rows/Toggle.pressed.connect(_on_toggle_pressed)
	_show_actor_status()
```

`$Actor` 按路径查找 Chapter 的子节点。`@onready` 让这次查找发生在 Chapter 的 `_ready()` 执行前。找到的节点保存在变量 `actor` 里，以后点击按钮就不必再查路径。

每次点击同一个按钮，都会执行 `_on_toggle_pressed()`：

```gdscript
func _on_toggle_pressed() -> void:
	if actor.is_inside_tree():
		remove_child(actor)
	else:
		add_child(actor)
	_show_actor_status()
```

- 点 **移出** 时，`is_inside_tree()` 为真。`remove_child(actor)` 解除父子关系，但不销毁节点。此时再用 `$Actor` 已经找不到它，变量 `actor` 仍然指向它。
- 点 **放回** 时，`is_inside_tree()` 为假。`add_child(actor)` 把原来的节点重新挂回 Chapter，没有创建新实例。
- 两个分支最后都调用 `_show_actor_status()`。它用 `actor.get_instance_id()` 读出 ID，再更新状态文字和按钮。**位置变了，ID 没变。**

如果在 Actor 仍在树外时退出本节，它不会随 Chapter 一起释放。因此脚本在 `_exit_tree()` 中检查它有没有父节点，没有就调用 `actor.free()`。

## 小练习

点 **Stop**，在本节的 `chapter.gd` 中找到 `remove_child(actor)`，在它下面以相同缩进加一行 `actor.name = "Guest"`。保存后重新运行，移出再放回。Remote 里这个节点应叫 Guest，画面上的 ID 应保持不变。

[课程目录](../../../index.md) · [下一节 · 入树回调](../04_callbacks/README.md)
