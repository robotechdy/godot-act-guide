# 00.2　Godot 的对象模型

**这一节只问一个问题**　把变量设成 `null`，它原来指向的对象还在吗？

## 前置知识

变量可以指向一个对象，这种联系叫**引用**。把变量设成 `null`，就断开了这条联系。本节同时观察两个对象。

```text
变量                 对象
actor ────────────→ Actor 节点（Node），场景里已经有了
token ────────────→ 一份资源（Resource），脚本运行时创建
```

第一次看到 `$Actor`、`@onready` 或 `pressed.connect(_release)`？可以先看[预备阅读 · 读懂 chapter.gd](GDSCRIPT.md)。跟着节点图读几行代码就行，不用另开场景。

## 启动本节实验

如果还没打开工程，在 Godot 4.8 的项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)。它在 `res://game/foundations/02_object_model/chapter.tscn`。
2. 点右上角 **Run Current Scene**（下图第 4 个按钮）。Node 和 Resource 旁都显示 `true`，表示两个对象都还在。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

## 操作与预期现象

1. 在编辑器左侧 **Scene → Remote** 展开 **root → Chapter**，找到 **Actor**。资源不属于节点树，所以在这里看不到它。
2. 点游戏中的 **放开引用**。Node 仍是 `true`，Resource 变成 `false`。回到 Remote，确认 Actor 还在。
3. 点 **Stop**，再点 **Run Current Scene**。两个值重新变成 `true`。

![放开引用后 Node 仍为 true，Resource 变为 false](../../../docs/screenshots/lab-02.png)

也可以点 **Stop**，再点 **Run Project → Part 0 · 基础知识 → 00.2 对象模型**。这时在 **root → Main → Content → Chapter** 下找 Actor。点底部的 **重置本节** 可以重新开始。

## 关键代码

打开挂在 Chapter 上的 [chapter.gd](chapter.gd)。先看它怎样得到两个对象。

```gdscript
var token := Resource.new()
var token_ref: WeakRef = weakref(token)

@onready var actor: Node = $Actor
@onready var actor_ref: WeakRef = weakref(actor)
```

- `Resource.new()` 新建一份资源，`token` 保存对它的引用。只要这个引用还在，资源就不会被自动释放。这叫**强引用**。
- `$Actor` 相当于 `get_node("Actor")`，从 Chapter 找到名为 Actor 的子节点。`@onready` 让这次查找等到子节点就绪后再执行。
- `weakref(...)` 为每个对象留一个**弱引用**。它能用来检查对象是否还在，又不会让资源多活一会儿。

```gdscript
func _ready() -> void:
	$Rows/Action.pressed.connect(_release)
	_show_status()
```

Chapter 就绪时，Godot 调用 `_ready()`。第一行沿着 **Chapter → Rows → Action** 找到按钮，约定点击时调用 `_release`。第二行立即显示初始结果。

```gdscript
func _release() -> void:
	actor = null
	token = null
	$Rows/Action.disabled = true
	_show_status()
```

点击后，脚本清空两个变量，禁用按钮，再调用 `_show_status()`。这时两个变量都是 `null`，为什么屏幕上的结果却不同？

```gdscript
var node_alive := actor_ref.get_ref() != null
var resource_alive := token_ref.get_ref() != null
```

`_show_status()` 用弱引用的 `get_ref()` 尝试取回**原来的对象**。`!= null` 就是在问「还能取到它吗？」

| 对象 | 点击后 | 原因 |
| --- | --- | --- |
| Actor 节点 | `true` | Node 不会因为变量被清空就自动释放。Actor 仍是 Chapter 的子节点，销毁 Chapter 时会一起销毁。 |
| 脚本创建的资源 | `false` | Resource 继承自 RefCounted，靠强引用计数管理寿命。`token` 是这份资源最后一个强引用。清空它后，计数降到零，资源自动释放。 |

## 小练习与自检

点 **Stop**，在 `_release()` 里把 `token = null` 改成 `# token = null`。`#` 把这一行变成注释，运行时会跳过它。

保存后点 **Run Current Scene**，再点 **放开引用**。现在两个结果都应是 `true`，因为 `token` 仍然指向那份资源。点 **Stop**，去掉 `#` 和后面的空格，保存还原。

## 延伸阅读 · Resource 从哪里继承了引用计数？

沿着下面的继承图往上看，Resource 经过 RefCounted 才到 Object，Node 则直接继承 Object。这里的连线表示「是哪种对象」。Scene 面板里的连线表示「挂在哪个节点下」。

```text
Object                    有对象 ID、属性、方法和信号
├── Node                  可以加入运行中的节点树
│   ├── Node3D            有 3D 变换
│   └── CanvasItem
│       └── Control       用于界面
└── RefCounted            用强引用计数管理寿命
	└── Resource          可保存、加载和共享的数据
		├── PackedScene   场景资源
		└── Theme         界面主题
```

参考 Godot 文档中的 [Node](https://docs.godotengine.org/en/stable/classes/class_node.html) 和 [RefCounted](https://docs.godotengine.org/en/stable/classes/class_refcounted.html)。

[上一节 · 00.1 认识编辑器](../01_editor_overview/README.md) · [课程目录](../../../index.md) · [下一节 · 00.3 场景与节点](../03_scene_and_node/README.md)
