# 02　怎样确认拿到的是同一个实例？

同一个 `actor.tscn` 可以生成多个运行对象。调试生成器或对象池时，资源路径相同、节点名字相似，都不足以确认你跟踪的是哪一个。

**前置知识（按需查阅）**　[00.3 实例化与入树](../../foundations/03_scene_and_node/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/02_instances/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。比较 A 和 B 旁边的实例 ID。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 02 场景实例**，用底部的 **重置本节** 重来。

## 操作

1. 比较画面上 A 和 B 旁边的数字。它们是 Godot 给这两个运行实例分配的 ID。
2. 保持游戏运行，回到编辑器左侧的 **Scene** 面板，点 **Remote** 查看运行中的节点树。
3. 展开 `root → Chapter`，再点 A 和 B 左边的小箭头。如果是从目录进入的，先展开 `root → Main → Content`，再找 Chapter。

## 预期现象

A 和 B 各有一个 Marker，两个实例的 ID 不同。每次运行时，具体数字可能变化。

| 在 Remote 展开 A 和 B | 在游戏里比较两个 ID |
| --- | --- |
| ![Chapter 下的 A 和 B 各自包含一个 Marker](../../../docs/screenshots/02-remote.png) | ![两个节点都来自 actor.tscn，显示的实例 ID 不同](../../../docs/screenshots/02-ids.png) |

切到 **Local** 只能看到正在编辑的源场景。A 和 B 是运行时才创建的，所以在 Local 里看不到它们。

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。`preload` 读入一份 [actor.tscn](actor.tscn) 场景资源。Chapter 就绪时，Godot 调用 `_ready()`。

```gdscript
extends PanelContainer

const ACTOR_SCENE := preload("res://game/tutorials/02_instances/actor.tscn")


func _ready() -> void:
	for actor_name in ["A", "B"]:
		var actor := ACTOR_SCENE.instantiate()
		actor.name = actor_name
		add_child(actor)

		$Rows/Result.text += str(actor.name, "     ID  ", actor.get_instance_id(), "\n")
```

- `instantiate()` 每次创建整棵子树。`add_child(actor)` 把本次的根节点挂到 Chapter 下。两次调用共享场景资源，节点各有自己的运行时身份。
- `get_instance_id()` 标识当前进程里的活对象。对同一个活节点改名、挪位置，这个 ID 保持不变。不要拿它做存档键，也别和场景文件的 `uid://` 或节点的 `unique_id` 混用。
- `$Rows/Result` 按相对路径找到显示结果的标签。数字只在本次运行中比较，不必和截图完全一致。

```text
同一份 actor.tscn
├── instantiate() → A（ID 甲）→ Marker
└── instantiate() → B（ID 乙）→ Marker
```

## 小练习与自检

点 **Stop**，在 `add_child(actor)` 后面加一行 `print(actor.get_node("Marker").get_instance_id())`，与上一行对齐。保存重跑。两个子节点都叫 Marker，**Output** 里仍会出现两个不同的 ID。停止后删除新增行并保存。

[上一节 · 01 节点路径](../01_scene_tree/README.md) · [课程目录](../../../index.md) · [下一节 · 03 移出与放回](../03_detach/README.md)
