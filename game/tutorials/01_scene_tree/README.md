# 01 节点路径

## 目标

沿着节点路径，找出 Actor 在运行中的位置。

**前置知识（按需查阅）**　[00.1 认识编辑器](../../foundations/01_editor_overview/README.md) · [00.6 查找节点与保存引用](../../foundations/06_node_access/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/01_scene_tree/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。记下画面上 Actor 的路径。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

要重新开始，点 **Stop**（第 3 个按钮，方块图标），再运行本节。从目录进入时，也可以点底部的 **重置本节**。

## 对比两种启动方式

1. 保持本节运行，在编辑器左侧的 **Scene** 面板点 **Remote**，查看正在运行的节点树。展开 `root → Chapter`，找到 Actor。
2. 点 **Stop**，再点 **Run Project**（第 1 个按钮）。在目录切到 **01–08 · 节点与脚本**，选 **01 节点路径**，再读一次画面上的路径。
3. 回到 **Scene → Remote**，从 `root` 开始逐层展开到 Actor。看看这次要多经过哪两个节点。

## 预期现象

两条路径的末尾都是 `Chapter/Actor`。从目录进入时，中间多了 `Main/Content`。

| 直接运行本节 | 从课程目录进入 |
| --- | --- |
| ![直接运行时，Chapter 在 root 下](../../../docs/screenshots/01-direct.png) | ![从目录进入时，Chapter 在 Main 的 Content 下](../../../docs/screenshots/01-menu.png) |
| `/root/Chapter/Actor` | `/root/Main/Content/Chapter/Actor` |

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。节点就绪时，Godot 调用它的 `_ready()`，把 Actor 的路径显示在画面上。

```gdscript
func _ready() -> void:
	var actor_path := $Actor.get_path()
	$Rows/Result.text = str(actor_path)
```

- `$Actor` 相当于 `get_node("Actor")`，从当前节点 Chapter 出发，找到名叫 Actor 的子节点。两种启动方式都能这样找到它。
- `get_path()` 返回从根窗口 `/root` 开始的完整路径。这里读的是节点在运行时的位置，不是磁盘上的 `.tscn` 文件路径。
- `$Rows/Result` 找到 Rows 下的 Result 标签。`str(actor_path)` 把路径转成文字，赋给标签的 `text` 后就能在画面上看到它。

**从目录进入时，为什么多了两层？** 直接运行本节时，Chapter 就在根窗口下。从目录选课时，[main.gd](../../main/main.gd) 的 `_open_chapter()` 执行了这一行：

```gdscript
content.add_child(entry.scene.instantiate())
```

`entry.scene.instantiate()` 创建本节的 Chapter，`content.add_child(...)` 把它挂到 Main 的 Content 下。所以 `$Actor` 的写法不变，读到的完整路径却多了 `Main/Content`。

## 小练习

点 **Stop**。在本节的 `chapter.gd` 中把 `$Actor.get_path()` 改成 `$Actor/Marker.get_path()`。保存后选回本节的 `chapter.tscn`，点 **Run Current Scene**。路径末尾应多出 `/Marker`。

[课程目录](../../../index.md) · [下一节 · 场景实例](../02_instances/README.md)
