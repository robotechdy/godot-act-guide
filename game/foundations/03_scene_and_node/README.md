# 00.3　场景与节点

## 目标

从一份场景资源创建两个实例，观察每个实例下面的 Marker。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/03_scene_and_node/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。确认实例数是 0。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.3 场景与节点**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

1. 点两次 **创建一个实例**。实例数应从 0 变成 1，再变成 2。
2. 在编辑器里打开 **Scene → Remote**，展开 `root → Chapter → Actors`。从目录进入时，Chapter 在 `root → Main → Content` 下。
3. 展开 Actor1 和 Actor2。各自下面都有一个 Marker。切换到 **Local**，Chapter 下的 Actors 仍是空的。

![点击两次后实例数为 2，最新实例为 Actor2](../../../docs/screenshots/lab-03.png)

```text
actor.tscn                 运行时的 Chapter
└── Actor                  ├── Rows
    └── Marker             └── Actors
                               ├── Actor1
                               │   └── Marker
                               └── Actor2
                                   └── Marker
```

点 **Stop**。在 FileSystem 双击本节的 [actor.tscn](actor.tscn)，它只有一个 Node3D 根节点和一个 Marker3D 子节点。这里把它当成 Unity 的 Prefab 来用。在 Godot 里，完整关卡和这样一棵很小的子树都可以保存为场景。

## 关键代码

选回本节 [chapter.tscn](chapter.tscn)，点 Chapter 旁的脚本图标。看 [chapter.gd](chapter.gd) 的这两处。

```gdscript
const ACTOR_SCENE := preload("res://game/foundations/03_scene_and_node/actor.tscn")
```

脚本加载时，`preload` 准备一份 `PackedScene` 资源。此时还没有 Actor 实例。`_ready()` 把按钮的按下信号连到 `_spawn`，每次点击都会执行：

```gdscript
var actor := ACTOR_SCENE.instantiate()
actor.name = "Actor" + str($Actors.get_child_count() + 1)
$Actors.add_child(actor)
```

1. `instantiate()` 创建整棵子树。此时 Marker 已有父节点 Actor，但这棵子树还没加入游戏。
2. `$Actors` 从 Chapter 找到用来存放实例的节点。第一次它有 0 个子节点，所以新名字是 Actor1。
3. `add_child` 把新实例挂到已入树的 Actors。此时才会在 Remote 中看到它和 Marker。界面再用 `get_child_count()` 显示数量。

`SceneTree` 管理运行中的树，`/root` 是根窗口。每份场景实例也有自己的根节点，例如 Actor1。`parent` 表示当前挂在哪里，`owner` 参与决定打包场景时保存哪些节点。这里的运行时操作不会写回文件。

## 小练习与自检

再运行本节并点三次。Actors 下面有几个直接子节点？有 3 个。算上每个 Marker，共新增 6 个节点。重开本节会回到 0。想让每次创建的子树都多一个节点，要编辑的是 `actor.tscn`。参阅 [PackedScene](https://docs.godotengine.org/en/stable/classes/class_packedscene.html)。

[上一节 · 00.2 对象模型](../02_object_model/README.md) · [课程目录](../../../index.md) · [下一节 · 00.4 GDScript 入门](../04_gdscript_basics/README.md)
