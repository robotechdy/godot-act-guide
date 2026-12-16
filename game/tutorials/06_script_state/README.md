# 06　两个按钮连到同一个回调，怎样区分来源？

Button 的 `pressed` 信号没有参数。若同一个函数要响应多个按钮，怎样让它知道被点击的是 A 还是 B？

**前置知识（按需查阅）**　[00.2 相对节点路径](../../foundations/02_object_model/README.md) · [00.6 查找节点](../../foundations/06_node_access/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/06_script_state/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。先看两个按钮上方的提示。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 06 绑定回调参数**，用底部的 **重置本节** 重来。

依次点 **A** 和 **B**，看回调拿到的节点名。两个按钮都没有单独的脚本，连接统一写在 Chapter 上。

| 点 A | 点 B |
| --- | --- |
| ![回调收到按钮 A](../../../docs/screenshots/06-A.png) | ![回调收到按钮 B](../../../docs/screenshots/06-B.png) |

## 关键代码

[chapter.gd](chapter.gd) 在 Chapter 就绪时沿 `Rows/Counters` 找到两个 Button。`_select` 是一个 Callable，可以交给信号，在信号发出时调用。

```gdscript
extends PanelContainer


func _ready():
	var a = $Rows/Counters/A
	var b = $Rows/Counters/B
	a.pressed.connect(_select.bind(a))
	b.pressed.connect(_select.bind(b))


func _select(source: Button) -> void:
	$Rows/Hint.text = str("回调收到的按钮    ", source.name)
```

1. `_select.bind(a)` 生成一个绑定了 A 的新 Callable。此时回调还没有执行。
2. `connect(...)` 把这个 Callable 连到 A 的 `pressed` 信号。B 也连接到同一个函数，绑定的参数改为 B。
3. 按下 A 时，信号本身没有传参。绑定的 Callable 把 A 传给 `source`，函数从 `source.name` 读回节点名，更新 Hint 标签。

```text
A.pressed ── 绑定 A ──→ _select(A) ──→ Hint 显示 A
B.pressed ── 绑定 B ──→ _select(B) ──→ Hint 显示 B
```

和 Python 的 `functools.partial` 相比，注意参数顺序。Godot 的 `bind` 把绑定参数放在信号本身传入的参数**后面**。这里信号恰好没有参数。

## 小练习与自检

点 **Stop**，只把第一条连接改成 `a.pressed.connect(_select.bind(b))`。保存重跑，点 A。如果参数来自信号自动提供的发送者，就应看到 A。实际显示 B，说明参数由连接时的 `bind` 决定。停止后恢复 `bind(a)` 并保存。

[Godot 的 Callable.bind() 说明](https://docs.godotengine.org/en/stable/classes/class_callable.html#class-callable-method-bind)

[上一节 · 05 释放节点](../05_queue_free/README.md) · [课程目录](../../../index.md) · [下一节 · 07 子节点分工](../07_composition/README.md)
