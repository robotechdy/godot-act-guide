# 00.5　脚本、类与实例

## 目标

让两个按钮使用同一份脚本，再从外部只清零其中一个。分清脚本文件、类型名和节点实例。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/05_scripts_and_classes/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。确认 A 和 B 都显示 0。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.5 脚本与实例**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

1. 在游戏里点两次 **A**，再点一次 **B**。两个按钮分别显示 2 和 1。
2. 点 **只清零 A**。A 回到 0，B 仍为 1。再点一次 A，现在两个数字相同，但两个按钮仍是独立的实例。
3. 在 **Scene → Local** 展开 `Chapter → Rows → Counters`。分别选中 A 和 B，查看 **Inspector → Script**。两个按钮都挂着 [counter.gd](counter.gd)。

![只清零 A 后，A 为 0，B 仍为 1](../../../docs/screenshots/lab-05.png)

## 关键代码

### 一个文件，两个实例

```gdscript
class_name PracticeCounter
extends Button

var count := 0
```

一个 GDScript 文件本身就定义了一个类。`class_name` 给它注册一个工程内能直接使用的名字，省略它也可以挂脚本。`extends Button` 让它继承按钮的 `pressed` 信号和 `text` 属性。每个实例都各自初始化一份 `count`。

在 Unity 中，一个 GameObject 可以挂多份 MonoBehaviour。这里一个节点同一时间最多直接挂一份脚本。Chapter 协调两个按钮，A 和 B 各自负责计数、显示。

```gdscript
func _ready() -> void:
	pressed.connect(_increment)
	_refresh()


func _increment() -> void:
	count += 1
	_refresh()


func reset_count() -> void:
	count = 0
	_refresh()
```

`_ready()` 由 Godot 在节点就绪时调用。`_increment` 是作者起的名字，通过 `connect` 才会在按下时被调用。点击 B 时，`count` 等价于 B 自己的 `self.count`。`_refresh()` 将按钮名和自己的数值写到文字里。

### 为什么只清零 A？

打开挂在 Chapter 上的 [chapter.gd](chapter.gd)：

```gdscript
@onready var first: PracticeCounter = $Rows/Counters/A


func _ready() -> void:
	$Rows/Action.pressed.connect(first.reset_count)
```

`@onready` 让脚本在就绪时沿路径找到 A，保存到类型为 `PracticeCounter` 的变量里。`first.reset_count` 指向 A 的方法。这里不加括号，因为现在只登记回调，等点击下方的按钮时才执行。

```mermaid
flowchart LR
    A[点击 A] --> A1[A.count 加一]
    B[点击 B] --> B1[B.count 加一]
    R[点击清零] --> A2[A.reset_count]
    A1 --> A3[更新 A 的文字]
    A2 --> A3
    B1 --> B3[更新 B 的文字]
```

## 小练习与自检

点 **Stop**，在 `chapter.gd` 中只把路径末尾的 `A` 换成 `B`，保存并运行。让两个按钮都计数后，点仍写着「只清零 A」的按钮。现在 B 会清零。按钮文字和实际连接是两件事。练习后把路径改回 A 并保存。

[上一节 · 00.4 GDScript 入门](../04_gdscript_basics/README.md) · [课程目录](../../../index.md) · [下一节 · 00.6 查找节点](../06_node_access/README.md)
