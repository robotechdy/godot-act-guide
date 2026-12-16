# 00.3　实例化完成，Actor 就进入运行树了吗？

从 Unity 迁移时，容易把创建 Prefab 实例和让它参与运行看作一步。Godot 可以先构造出完整的节点子树，再决定把它挂在哪里。

**先认清两个对象。** [actor.tscn](actor.tscn) 保存了 Actor 和它的子节点 Marker。加载它得到 `PackedScene` 场景资源。`SceneTree` 管理游戏当前的运行树，编辑器通过 **Scene → Remote** 显示这棵树。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/03_scene_and_node/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。`is_inside_tree()` 检查节点是否已加入运行树。比较画面中的两次检查。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.3 实例化与入树**，用底部的 **重置本节** 重来。

![实例化后尚未入树，挂到 Actors 后已入树](../../../docs/screenshots/lab-03.png)

在 **Scene → Remote** 展开 **root → Chapter → Actors → Actor**，能看到 Marker。从目录进入时，Chapter 在 **root → Main → Content** 下。切回 **Local**，本节的 Actors 仍然是空的。

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。`preload` 在加载脚本时读入固定路径的场景资源。`res://` 从工程根目录开始。Chapter 就绪时，Godot 调用 `_ready()`。

```gdscript
extends PanelContainer

const ACTOR_SCENE = preload("res://game/foundations/03_scene_and_node/actor.tscn")


func _ready():
	var actor = ACTOR_SCENE.instantiate()
	var before = actor.is_inside_tree()
	$Actors.add_child(actor)
	var after = actor.is_inside_tree()
	$Rows/Result.text = str("instantiate()    ", before, "\nadd_child()    ", after)
```

`instantiate()` 已经创建了 Actor 和 Marker。此时可以配置它们。`$Actors` 从 Chapter 找到名叫 Actors 的容器节点。这个父节点已经在运行树里，所以 `add_child(actor)` 让整棵子树一起入树。

```text
instantiate() 之后                $Actors.add_child(actor) 之后
Chapter         Actor             Chapter
└── Actors      └── Marker        └── Actors
                                      └── Actor
                                          └── Marker
```

父子关系和是否入树是两个问题。Marker 在第一次检查时已经有父节点 Actor，但它们都还在运行树外。

## 小练习与自检

点 **Stop**，只把 `before` 的右边改成 `actor.has_node("Marker")`。保存后重跑。第一行变为 `true`，它现在回答的是「Marker 已经存在吗」。第二行仍为 `true`。把第一行的检查恢复为 `actor.is_inside_tree()` 并保存。

如果 Actor 的 `_enter_tree()` 或 `_ready()` 要读生成配置，就在挂到已入树的父节点之前赋好值。构造回调 `_init()` 在实例化时已经执行，不能靠这一步给它传值。

[上一节 · 00.2 相对节点路径](../02_object_model/README.md) · [课程目录](../../../index.md) · [下一节 · 00.4 就绪顺序](../04_gdscript_basics/README.md)
