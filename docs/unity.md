# 从 Unity 理解 Godot

遇到熟悉的概念时，可以用这张表核对自己的理解。想从 C# 转到 GDScript，先看[变量和函数怎么写](../game/foundations/04_gdscript_basics/README.md)，再看[脚本怎样挂到节点上](../game/foundations/05_scripts_and_classes/README.md)。

| Unity 经验 | 在 Godot 里观察什么 |
| --- | --- |
| Hierarchy | [第 1 节](../game/tutorials/01_scene_tree/README.md)中，`SceneTree` 管理运行中的节点树。路径从根窗口 `/root` 开始。 |
| Scene 和 Prefab | [第 2 节](../game/tutorials/02_instances/README.md)的 Actor 只含两个节点，也可以保存成场景。加载 `.tscn` 得到 `PackedScene`，调用 `instantiate()` 创建实例。 |
| GameObject | `Node` 提供树结构。需要 3D 变换时可用 `Node3D`，做界面时可用 `Control`。 |
| MonoBehaviour | 一个节点同一时间最多挂一个脚本。[第 6 节](../game/tutorials/06_script_state/README.md)中，两个节点可以复用同一份脚本，各自保存计数。 |
| 组件协作 | [第 7 节](../game/tutorials/07_composition/README.md)让 State 子节点管理数据。[第 8 节](../game/tutorials/08_signals/README.md)让它发信号通知界面。 |
| ScriptableObject | 可编辑、可保存的配置常用 `Resource`。多个节点引用同一份资源时，修改可能彼此可见。 |
| 序列化字段 | 用 `@export` 在 Inspector 里编辑属性。[00.7](../game/foundations/07_editor_integration/README.md) 从课程目录追到场景文件里的配置。 |

## 读懂类名

下面只列出本课程会遇到的部分继承关系。`extends Button` 表示脚本定义的类继承 Button。

```text
Object
├── Node
│   ├── Node3D
│   └── CanvasItem
│       ├── Node2D
│       └── Control
└── RefCounted
    └── Resource
        ├── PackedScene
        └── Script
```

## 保存与运行

`parent` 决定节点挂在哪里。`owner` 参与决定保存场景时会包含哪些节点。运行时用 `add_child()` 加入的节点不会因此写回原来的 `.tscn`。

[返回课程目录](../index.md)
