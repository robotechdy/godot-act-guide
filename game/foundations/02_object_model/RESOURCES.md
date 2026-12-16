# 选读　清空变量后，资源还在吗？

`Label` 是节点。清空一个指向它的变量，节点仍能留在场景里。`Resource` 是用来存数据的对象，例如一份文字样式。它的寿命取决于还有多少个**强引用**指向它。

## 哪一次赋值会让资源被释放？

`Resource.new()` 创建一份新资源。下面的 `first` 和 `second` 都是变量，各自保存了对同一份资源的引用。这样的引用会让资源继续存在，叫强引用。两个例子都只写出函数里面的代码，可以直接按顺序读。

```gdscript
var first = Resource.new()
var second = first
first = null
second = null
```

| 执行完哪一行 | 还有谁指向这份资源 | 资源还在吗？ |
| --- | --- | --- |
| `var first = Resource.new()` | first | 在 |
| `var second = first` | first、second | 在，两个变量共用一份 |
| `first = null` | second | 在 |
| `second = null` | 没有了 | 自动释放 |

**关键是最后一个强引用。** 本例中的资源没有交给其他对象保存，所以清空 `second` 时强引用数正好降到零。

## 怎样观察，又不让资源多活一会儿？

下面是独立的例子。`weakref(...)` 创建一个弱引用。它可以观察目标，同时不会增加目标的强引用数。

```gdscript
var item = Resource.new()
var observer = weakref(item)
print(observer.get_ref() != null)
item = null
print(observer.get_ref() != null)
```

`get_ref()` 尝试取回对象。对象已经释放时，它会返回 `null`。`!=` 表示「不等于」，所以 `!= null` 在这里检查能否取回对象。

`print(...)` 把结果写到 Godot 的 **Output** 面板。第一次输出 `true`，说明对象还在。第二次输出 `false`，说明对象已经释放。`observer` 还在，但它不会留住资源。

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

[回到 00.2 对象模型](README.md)
