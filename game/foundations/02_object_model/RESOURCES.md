# 选读　节点和资源由谁释放？

从 [00.8 的标签样式](../08_resources_and_paths/README.md) 出发。Label 是节点，LabelSettings 是它引用的资源。替换样式会改变资源的引用关系，Label 仍然在原来的节点树位置。

## Node 和 Resource 的寿命

- **Node** 由代码或父节点的销毁流程释放。`remove_child()` 只解除父子关系。若节点已脱离父节点，需要自己决定重新挂载还是释放。
- **Resource** 继承自 RefCounted。最后一个强引用消失时，它会被自动释放。脚本常量、其他节点的属性也可能持有引用。因此替换一个 Label 的样式，不能证明旧样式已释放。

## 怎样检查释放时机？

在任意节点的 `_ready()` 里读下面这个独立例子。用新建的资源排除其他使用者。`weakref` 返回的观察对象不会延长目标寿命。

```gdscript
var style = LabelSettings.new()
var observer = weakref(style)
print(observer.get_ref() != null)
style = null
print(observer.get_ref() != null)
```

Output 依次显示 `true`、`false`。`get_ref()` 在目标被释放后返回 `null`。如果在清空变量之前把样式赋给场景里的 Label，那个属性也会持有强引用，第二次检查就仍为 `true`。

## 为什么节点和资源的行为不同？

下面画的是类型继承关系。沿线向上看，Resource 继承了 RefCounted 的引用计数机制。Node 则直接继承 Object。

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

[返回 00.8 资源与路径](../08_resources_and_paths/README.md) · [实验 05 释放节点](../../tutorials/05_queue_free/README.md)
