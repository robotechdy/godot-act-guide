# 02 场景实例

## 目标

用同一份场景创建两个节点，凭实例 ID 区分它们。

**前置知识（按需查阅）**　[00.3 场景与节点](../../foundations/03_scene_and_node/README.md) · [00.8 资源与文件路径](../../foundations/08_resources_and_paths/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/02_instances/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。画面会列出 A 和 B 的实例 ID。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **02 场景实例**。此时可点底部的 **重置本节** 重新开始。

## 操作

1. 比较画面上 A 和 B 旁边的数字。它们是 Godot 给这两个运行实例分配的 ID。
2. 保持游戏运行，回到编辑器左侧的 **Scene** 面板，点 **Remote** 查看运行中的节点树。
3. 展开 `root → Chapter`，再点 A 和 B 左边的小箭头。如果是从目录进入的，先展开 `root → Main → Content`，再找 Chapter。

## 预期现象

A 和 B 各有一个 Marker，两个实例的 ID 不同。每次运行时，具体数字可能变化。

| Remote：展开 A 和 B | 游戏画面：比较两个 ID |
| --- | --- |
| ![Chapter 下的 A 和 B 各自包含一个 Marker](../../../docs/screenshots/02-remote.png) | ![两个节点都来自 actor.tscn，显示的实例 ID 不同](../../../docs/screenshots/02-ids.png) |

切到 **Local** 只能看到正在编辑的源场景。A 和 B 是运行时才创建的，所以在 Local 里看不到它们。

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。先看它从哪里拿到创建 A 和 B 的模板：

```gdscript
const ACTOR_SCENE := preload("res://game/tutorials/02_instances/actor.tscn")
```

`preload()` 在加载脚本时读入 [actor.tscn](actor.tscn)。`ACTOR_SCENE` 保存的是一份场景资源（`PackedScene`）。此时还没有 A 和 B。

Chapter 就绪时，Godot 调用 `_ready()`：

```gdscript
func _ready() -> void:
	for actor_name in ["A", "B"]:
		var actor := ACTOR_SCENE.instantiate()
		actor.name = actor_name
		add_child(actor)

		$Rows/Result.text += str(actor.name, "     ID  ", actor.get_instance_id(), "\n")
```

1. 循环先取名字 A，再取名字 B。每轮都调用一次 `instantiate()`，创建一棵新的子树，里面有 Actor 和它的子节点 Marker。
2. `actor.name = actor_name` 给这棵子树的根节点改名。`add_child(actor)` 把它挂到 Chapter 下，这时才能在 Remote 里看到它。
3. `actor.get_instance_id()` 读取本轮创建的节点的 ID。`+=` 把结果追加到标签末尾，`\n` 换行，所以 A 和 B 的数字能同时显示。

**两个 ID 不同的原因是调用了两次 `instantiate()`。** 如果只给同一个节点改名，它的 ID 不会变。

```mermaid
flowchart TD
    P["actor.tscn"] -->|instantiate| A["A"]
    P -->|instantiate| B["B"]
    A --> M1["Marker"]
    B --> M2["Marker"]
```

## 小练习

点 **Stop**，在 [actor.tscn](actor.tscn) 的 Actor 下添加名为 Sensor 的 Node。保存后选回本节的 `chapter.tscn`，点 **Run Current Scene**。Remote 里 A 和 B 应各有一个 Sensor。

[课程目录](../../../index.md) · [下一节 · 移出与放回](../03_detach/README.md)
