# 00.4　父节点什么时候能读到子节点的初始化结果？

Chapter 要读取下层标签 Result 在 `_ready()` 中写入的文字。只要节点路径已经可用，就能读到这段文字吗？

## 三个时机，先分开看

本节的 [chapter.tscn](chapter.tscn) 已经保存了 **Chapter → Rows → Result** 这条路径。Result 的直接父节点是 Rows，Chapter 是这棵子树的根。`$Rows/Result` 从 Chapter 查找这个标签。

- `_enter_tree()` 是节点进入运行树时的回调。父节点先收到，子节点随后收到。
- `_ready()` 是就绪回调。首次进入时，已有的子节点先就绪，父节点随后就绪。
- 普通成员初始化发生在脚本实例构造期间，这时场景里的子节点可能还没装好。`@onready` 修饰成员变量。它把右侧表达式的求值推迟到这个节点即将执行 `_ready()` 时。求值后就保存结果，不会跟踪属性后续的变化。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/04_gdscript_basics/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。打开编辑器底部的 **Output**，按顺序看三条日志。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.4 就绪顺序**，用底部的 **重置本节** 重来。

![父节点进入时读到场景初值，延迟初始化读到子节点已就绪](../../../docs/screenshots/lab-04.png)

## 关键代码

**先看写入者。** [result.gd](result.gd) 挂在 Result 上。场景文件给它的 Text 是「场景初值」，就绪时才改写。

```gdscript
extends Label


func _ready():
	text = "子节点已就绪"
	print("Result._ready()    ", text)
```

**再看读取者。** [chapter.gd](chapter.gd) 挂在 Chapter 上。`early` 是入树时读出的文字，`snapshot` 是就绪前保存的文字。

```gdscript
extends PanelContainer

var early: String
@onready var snapshot = $Rows/Result.text


func _enter_tree():
	early = $Rows/Result.text
	print("Chapter._enter_tree()    ", early)


func _ready():
	print("Chapter._ready()    ", snapshot)
	$Rows/Hint.text = str("_enter_tree()    ", early, "        @onready    ", snapshot)
```

按下面的顺序对照 Output。第三步是赋值，只有另外三步会打印日志。

```text
Chapter._enter_tree()   读取「场景初值」
  └─ Result._ready()    写入「子节点已就绪」
Chapter 的 @onready     保存「子节点已就绪」
Chapter._ready()        打印刚才保存的字符串
```

这里 Chapter 入树时能找到 Result，因为场景实例已经包含这棵子树。**能找到节点，不代表它的初始化已经执行。** 如果子节点稍后才由代码添加，`@onready` 也不会等待这个未来的节点。

## 小练习与自检

点 **Stop**。在 Chapter 的 `_ready()` 中，紧挨着 `print` 前加一行 `$Rows/Result.text = "后来改写"`。保存后重新运行。

金色标签显示「后来改写」，上方的 `@onready` 结果和最后一条日志仍是「子节点已就绪」。保存下来的字符串没有随标签一起变。点 **Stop**，删除新增的一行并保存。

[Godot 的 Node 回调顺序](https://docs.godotengine.org/en/stable/classes/class_node.html) · [GDScript 的 @onready](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)

[上一节 · 00.3 实例化与入树](../03_scene_and_node/README.md) · [课程目录](../../../index.md) · [下一节 · 00.5 脚本类型](../05_scripts_and_classes/README.md)
