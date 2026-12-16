# 00.2　Godot 的对象模型

## 目标

比较两个变量都被赋为 `null` 后，为什么一个对象仍在，另一个已经被释放。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/02_object_model/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。确认 Node 和 Resource 旁边都显示 true，表示对象还存在。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.2 对象模型**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

1. 在编辑器左侧的 **Scene → Remote** 展开 `root → Chapter`，找到 Actor。从目录进入时，Chapter 在 `root → Main → Content` 下。
2. 点游戏中的 **放开引用**。Node 旁仍是 `true`，Resource 旁变成 `false`。回到 Remote，Actor 还在。
3. 重开本节。两个值重新变成 `true`。即使这时资源存在，Remote 里也没有叫 token 的节点。

![放开引用后 Node 仍为 true，Resource 变为 false](../../../docs/screenshots/lab-02.png)

## 看懂对象的类型

下面画的是继承关系。沿线向上读，Node 和 Resource 都是一种 Object。Scene 面板画的是父子关系，Actor 挂在 Chapter 下面，表示 Chapter 包含它。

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

Unity 的 GameObject 总有 Transform。这里的 Actor 用普通 `Node` 就够了，因为实验只关心它是否还活着。`token` 是脚本新建的一份资源，只有数据，不占节点树的位置。

## 关键代码

打开 [chapter.gd](chapter.gd)。`$Actor` 取得子节点，`@onready` 让这次查找等到场景就绪时进行。

```gdscript
var token := Resource.new()
var token_ref: WeakRef = weakref(token)

@onready var actor: Node = $Actor
@onready var actor_ref: WeakRef = weakref(actor)
```

`weakref` 创建弱引用，可以观察对象有没有被释放，同时不会让资源因这次观察多活一会儿。点击按钮后，`_release()` 把 `actor` 和 `token` 都设为 `null`。`_show_status()` 重新检查：

```gdscript
var node_alive := actor_ref.get_ref() != null
var resource_alive := token_ref.get_ref() != null
```

- **Actor** 仍挂在 Chapter 下面。普通节点不会因变量清空自动释放。销毁 Chapter 时，它的子节点会一起销毁。把子节点移出树后则需要单独管理它。
- **token** 的最后一个强引用消失，引用计数降到零，资源自动释放。弱引用再调用 `get_ref()` 就得到 `null`。如果两个引用计数对象互相持有强引用，计数可能一直降不到零。

## 小练习与自检

点 **Stop**，在 `_release()` 里把 `token = null` 这一行暂时用 `#` 注释掉。保存、运行、点击按钮。现在两个结果都应是 `true`，因为 `token` 还引用着那份资源。练习后恢复这一行并保存。

延伸阅读：[Node](https://docs.godotengine.org/en/stable/classes/class_node.html) 和 [RefCounted](https://docs.godotengine.org/en/stable/classes/class_refcounted.html)。

[上一节 · 00.1 认识编辑器](../01_editor_overview/README.md) · [课程目录](../../../index.md) · [下一节 · 00.3 场景与节点](../03_scene_and_node/README.md)
