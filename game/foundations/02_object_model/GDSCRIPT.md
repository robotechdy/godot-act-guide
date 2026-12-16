# 00.2 预备阅读　读懂 chapter.gd

只看代码就能读完，不用启动 Godot。下面的例子来自本节的 [chapter.gd](chapter.gd) 和 [chapter.tscn](chapter.tscn)。

## 1. 为什么这次要写 `$Rows/Result.text`？

[00.1](../01_editor_overview/chapter.gd) 的脚本挂在一个显示文字的节点（Label）上。写 `text = "正在运行"`，改的就是它自己的文字。

本节脚本挂在 **Chapter** 上，要改的是 **Result** 的文字。先看这几个节点的位置。

```text
Chapter  (PanelContainer)  ← chapter.gd 在这里
├── Actor  (Node)
└── Rows   (VBoxContainer)
    ├── …  省略了三个标签
    ├── Result  (Label)
    └── Action  (Button)
```

`extends PanelContainer` 说明脚本扩展了哪种节点。**从哪里开始找，取决于脚本挂在哪个节点上。** 这几个 `$` 写法都从 Chapter 出发，按节点名往下找。

| 简写 | 完整写法 | 找到谁 |
| --- | --- | --- |
| `$Actor` | `get_node("Actor")` | Chapter 下的 Actor |
| `$Rows` | `get_node("Rows")` | Chapter 下的 Rows |
| `$Rows/Result` | `get_node("Rows/Result")` | Rows 下的文字标签 |
| `$Rows/Action` | `get_node("Rows/Action")` | Rows 下的按钮 |

读 `$Rows/Result.text` 时，在点号前停一下。`/` 表示再往下一层，`.` 表示访问找到的节点上的属性或方法。这里访问的是 Result 的 `text` 属性。

## 2. `$Actor` 和 `actor` 有什么区别？

```gdscript
@onready var actor: Node = $Actor
```

从右往左读这行。

- `$Actor` 找到场景里已经有的 **Actor** 节点，大小写要和节点名一致。
- `var actor: Node` 声明一个叫 `actor` 的变量，冒号后是类型。`=` 把找到的节点的引用存进变量。以后写 `actor` 就能用它。
- `@onready` 让 Godot 等到 Chapter 的子节点都准备好、即将调用 Chapter 的 `_ready()` 时，再给这个变量赋初值。

对照另一行。

```gdscript
var token := Resource.new()
```

`Resource.new()` 新建一份资源。`:=` 让 GDScript 根据右边的表达式推断变量类型，这里推断出 `Resource`。新建资源不用等子节点就绪，所以这里没有 `@onready`。

## 3. 为什么 `connect(_release)` 里的函数名后面没有括号？

```gdscript
func _ready() -> void:
	$Rows/Action.pressed.connect(_release)
	_show_status()
```

`func` 定义函数，`-> void` 表示函数不返回值。冒号下面缩进的两行是函数体。Godot 在 Chapter 就绪时自动调用 `_ready()`。

1. `$Rows/Action` 找到按钮。`pressed` 是按钮被按下时发出的信号。`connect(_release)` 把函数交给信号，等点击时再执行。
2. `_show_status()` 带括号，表示现在就调用它。所以还没点按钮，画面上就有一组结果。

`_release` 和 `_show_status` 是本节自己起的函数名。开头的 `_` 不会让 Godot 自动调用它们。

## 4. 点按钮后，哪些东西变了？

```gdscript
func _release() -> void:
	actor = null
	token = null
	$Rows/Action.disabled = true
	_show_status()
```

前两行让两个变量都不再指向原来的对象。第三行把按钮的 `disabled` 属性设为 `true`，这样就不能再点一次。最后一行重新显示结果。

## 5. 变量都清空了，还怎么检查对象？

```gdscript
var token_ref: WeakRef = weakref(token)
```

脚本在清空变量之前就做了这一步。`WeakRef` 是类型名，`weakref(token)` 创建一个弱引用。它能帮我们找到原来的对象，同时不会延长对象的寿命。脚本对 `actor` 也做了同样的事。

```gdscript
var resource_alive := token_ref.get_ref() != null
```

分两步读。`get_ref()` 尝试取回对象，如果对象已经释放，就得到 `null`。`!=` 表示「不等于」，所以能取回对象时，`resource_alive` 就是 `true`，否则是 `false`。

留意 `var` 写在哪里。写在函数外的 `token_ref` 可以在多次调用之间保留。写在 `_show_status()` 里的 `resource_alive` 只在这个函数里用，每次调用都会重新计算。

```gdscript
$Rows/Result.text = str("Node    ", node_alive, "          Resource    ", resource_alive)
```

`str(...)` 把文字和两个判断结果拼成一段字符串。左边就是开头读过的写法，把这段文字显示在 Result 上。

**读完试一下**　假如把查找按钮的代码写在 Rows 自己的脚本里，应该怎么写？

从 Rows 出发，Action 就在下一层，所以写 `$Action`。原来的 `$Rows/Action` 会先去找 Rows 下面另一个叫 Rows 的节点。

[回到 00.2，看看清空变量后哪个对象还在](README.md)
