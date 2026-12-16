# 从 Unity 理解 Godot

把 Unity 经验当作初始假设，再用右边的实验确认 Godot 的行为。脚本写法可以先查[相对路径](../game/foundations/02_object_model/GDSCRIPT.md)和[父子就绪顺序](../game/foundations/04_gdscript_basics/README.md)。

| Unity 经验 | 在 Godot 里观察什么 |
| --- | --- |
| Hierarchy | [第 1 节](../game/tutorials/01_scene_tree/README.md)中，`SceneTree` 管理运行中的节点树。路径从根窗口 `/root` 开始。 |
| Scene 和 Prefab | [第 2 节](../game/tutorials/02_instances/README.md)的 Actor 只含两个节点，也可以保存成场景。加载 `.tscn` 得到 `PackedScene`，调用 `instantiate()` 创建实例。 |
| GameObject | `Node` 提供树结构。需要 3D 变换时可用 `Node3D`，做界面时可用 `Control`。 |
| MonoBehaviour | 每个节点最多直接挂一份脚本。[00.5](../game/foundations/05_scripts_and_classes/README.md) 用 `is` 判断脚本类型，[实验 07](../game/tutorials/07_composition/README.md) 把第二份行为拆给子节点。 |
| Transform.Find | [00.2](../game/foundations/02_object_model/README.md) 从调用节点解析 `$Rows/Result`。换脚本挂点后，相同字符串可能查不到。 |
| Start / OnEnable | [00.4](../game/foundations/04_gdscript_basics/README.md) 对比首次入树和就绪。再次挂载时默认只重复入树回调，见[实验 04](../game/tutorials/04_callbacks/README.md)。 |
| Destroy | [实验 05](../game/tutorials/05_queue_free/README.md) 在同一帧分别检查是否已排队和实例是否仍有效。 |
| Button.onClick | [实验 06](../game/tutorials/06_script_state/README.md) 用 `pressed.connect` 注册回调，用 `bind` 补充参数。 |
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
