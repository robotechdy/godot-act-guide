# 01　场景嵌套后，绝对路径还能用吗？

`chapter.tscn` 既能独立启动，也能作为子场景装进主场景。要在两种入口下都找到 Actor，脚本能不能把 `/root/Chapter/Actor` 写死？

**前置知识（按需查阅）**　[00.1 认识编辑器](../../foundations/01_editor_overview/README.md) · [00.2 相对节点路径](../../foundations/02_object_model/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/01_scene_tree/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。先记下 Actor 的完整路径。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

独立运行时，点 **Stop** 再运行即可重试。从目录进入时，点底部的 **重置本节**。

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
- `get_path()` 返回从根窗口 `/root` 开始的 NodePath。它描述节点在运行树中的位置。文件路径 `res://…/chapter.tscn` 在这两次运行中都没有变。
- `$Rows/Result` 找到 Rows 下的 Result 标签。`str(actor_path)` 把路径转成文字，赋给标签的 `text` 后就能在画面上看到它。

**从目录进入时，为什么多了两层？** 直接运行本节时，Chapter 就在根窗口下。从目录选课时，[main.gd](../../main/main.gd) 的 `_open_chapter()` 执行下面这行。

```gdscript
content.add_child(entry.scene.instantiate())
```

`entry.scene.instantiate()` 创建本节的 Chapter，`content.add_child(...)` 把它挂到 Main 的 Content 下。所以 `$Actor` 的写法不变，读到的完整路径却多了 `Main/Content`。

## 小练习与自检

点 **Stop**。在本节 `chapter.gd` 的 `_ready()` 末尾加一行 `print(has_node("/root/Chapter/Actor"))`。保存，在两种入口各运行一次，看编辑器底部 **Output**。

直接运行得到 `true`，从目录进入得到 `false`。画面却两次都能显示 Actor 的路径，因为 `$Actor` 只依赖它与 Chapter 的相对位置。停止后删除新增行并保存。

[上一节 · 00.9 断点调试](../../foundations/09_debugging_basics/README.md) · [课程目录](../../../index.md) · [下一节 · 02 场景实例](../02_instances/README.md)
