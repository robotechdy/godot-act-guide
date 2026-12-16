# 00.2　用四个小例子读懂 GDScript

每个例子都能单独读。短片段只写函数里面的几行，不用把它们拼起来。

## 1. `var` 和 `=` 各做什么？

假设你想记住一段文字，稍后再换掉它。

```gdscript
var message = "等待启动"
message = "正在运行"
```

`var` 声明一个变量，`message` 是你给它起的名字。`=` 把右边的值存到左边。第二行沿用已有的变量，所以不用再写 `var`。

**读完两行**，`message` 的值是 `"正在运行"`。这两行只改了变量，屏幕上还没有显示这段文字。

## 2. `self` 指的是谁？

假设下面的脚本挂在名叫 Result 的文字标签上。`extends Label` 表示脚本扩展了标签，Godot 在标签就绪时调用 `_ready()`。

```gdscript
extends Label

func _ready():
	self.text = "你好"
```

`self` 指当前这个标签，`text` 是它显示的文字。点号把两者连起来。这里的 `self.text = "你好"` 也可以简写成 `text = "你好"`。

**换个挂点试想一下**，如果把这份脚本挂在 Title 标签上，`self` 就指 Title，显示「你好」的也会是 Title。

## 3. `label.text` 改的是谁的文字？

假设代码在 Result 标签就绪时执行。`self` 指 Result，`var label` 声明一个名叫 `label` 的变量。

```gdscript
var label = self
label.text = "你好"
```

第一行把指向 Result 的引用存进变量。第二行通过这个引用改了 Result 的 `text` 属性。场景里始终只有这一个 Result。

```text
self  ──┐
        ├──→ Result 标签，显示「你好」
label ──┘
```

**可以换名字吗？** 可以。把两行里的 `label` 都换成 `target`，显示结果一样。场景里的节点名仍然叫 Result。

## 4. `null` 清空了什么？

假设有一个正在显示「你好」的标签。下面的代码在这个标签上执行，`self` 就是它自己。

```gdscript
var label = self
label = null
```

第一行让变量 `label` 指向标签。第二行把 `null` 赋给变量，表示它现在没有指向任何对象。标签仍显示「你好」。

**还能用 `label.text` 吗？** 不能。此时 `label` 已经找不到标签了。脚本仍可以用 `self.text` 读到「你好」。

[回到 00.2 实验，看看这几行怎样连起来](README.md)
