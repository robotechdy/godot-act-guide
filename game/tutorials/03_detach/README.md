# 03　从 Remote 消失，实例还在吗？

做对象池时，如果调用 `remove_child()`，当前对象还能原样挂回去吗？用运行树和实例 ID 两份证据判断。

**前置知识（按需查阅）**　[00.6 查找节点](../../foundations/06_node_access/README.md) · [02 场景实例](../02_instances/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/03_detach/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。先记住「树内」后面的 ID。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 03 移出与放回**，用底部的 **重置本节** 重来。

## 操作

1. 记下画面上的 ID。保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter`，找到 Actor。直接运行时，Chapter 在 `root` 下。从目录进入时，它在 `root → Main → Content` 下。
2. 回到游戏点 **移出**。看一眼 ID，再看 Remote 里还有没有 Actor。
3. 点 **放回**，再次对照 ID 和节点树。不要在两次点击之间重置本节。

## 预期现象

位置从「树内」变成「树外」，再回到「树内」。三次显示的 ID 相同。

| 刚启动时 | 点「移出」后 |
| --- | --- |
| ![树内的 Actor 和移出按钮](../../../docs/screenshots/03-in.png) | ![树外的 Actor 仍显示相同的 ID，按钮变为放回](../../../docs/screenshots/03-out.png) |
| ![Remote 中 Chapter 下有 Actor 和 Rows](../../../docs/screenshots/03-attached.png) | ![Remote 中 Chapter 下只剩 Rows](../../../docs/screenshots/03-detached.png) |

Remote 只显示树内节点。移出后脚本仍能读出同一个 ID，证明这个对象还活着。

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。第一次就绪时先保存 Actor 的引用，再把切换按钮的 `pressed` 信号连到处理函数。

```gdscript
@onready var actor: Node = $Actor

func _ready() -> void:
	$Rows/Toggle.pressed.connect(_on_toggle_pressed)
	_show_actor_status()
```

`$Actor` 按路径查找 Chapter 的子节点。`@onready` 让这次查找发生在 Chapter 的 `_ready()` 执行前。找到的节点保存在变量 `actor` 里，以后点击按钮就不必再查路径。

每次点击都执行 `_on_toggle_pressed()`。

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

## 树外节点由谁清理？

Unity 里停用 GameObject 时，父子关系还在。这里 `remove_child` 直接解除了关系。如果 Actor 在树外时重置本节，销毁 Chapter 就无法连带销毁它。Chapter 离树时会收到 `_exit_tree()`。

```gdscript
func _exit_tree() -> void:
	# 退出本节时，只有已经移出的节点需要单独释放。
	if actor.get_parent() == null:
		actor.free()
```

这个场景在退出时会丢弃 Chapter，所以脚本立即释放已脱离的 Actor。如果设计成整个 Chapter 都要复用，退出树时就要另外决定是否保留它。

## 小练习与自检

点 **Stop**，在 `remove_child(actor)` 下以相同缩进加 `actor.name = "Guest"`。保存重跑，移出再放回。Remote 里出现 Guest，ID 保持不变。再点一次仍能移出，说明回调用的是已保存的引用。停止后删掉新增行并保存。

[上一节 · 02 场景实例](../02_instances/README.md) · [课程目录](../../../index.md) · [下一节 · 04 入树回调](../04_callbacks/README.md)
