# 00.9　从接收信号的断点找到发送者

Godot 的信号可以同步触发另一个脚本。假如你在界面刷新时暂停，调用栈里还能找到发信号的那一行吗？

本节有两条连接。按钮按下发出 `pressed`，Score 负责更新分数。Score 再用自己的 `changed_score` 信号把分数发给 Chapter。这里用默认的同步连接。

```text
Action.pressed → Score.add_points() → changed_score.emit(3)
                                            ↓
                                   Chapter._show_score(3)  ← 在这里暂停
```

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/09_debugging_basics/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。先点一次 **加分**，看到 3 后点 **Stop**。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.9 断点调试**，用底部的 **重置本节** 重来。

## 操作与预期现象

![一次加分后界面显示 3](../../../docs/screenshots/lab-09.png)

### 让程序停在显示分数之前

1. 在 **Scene** 面板点击根节点 Chapter 右侧的脚本图标，打开 [chapter.gd](chapter.gd)。找到 `_show_score` 里的 `$Rows/Result.text = str(points)`。
2. 点击该行行号左侧的空白处，出现红点就是设置好了断点。确认选中的是本节场景，再点 **Run Current Scene**。
3. 点一次 **加分**。编辑器应停在赋值这一行。此时分数已传进来，当前行尚未执行。游戏可能暂时不响应，这是暂停时的正常现象。

![赋值行左侧的红点和执行箭头](../../../docs/screenshots/foundations-breakpoint.png)

### 从接收者找到发送者

打开底部 **Debugger → Stack Trace**。对照这两个 GDScript 栈帧，检查信号发出时传了什么值。

![第 0 帧的 Locals 里 points 是 3，下面还有第 1 帧](../../../docs/screenshots/foundations-stack.png)

1. 在 **Stack Frames** 选第 0 帧，即当前的 `_show_score`。在 **Locals** 里找到参数 `points`，第一次点击应为 3。
2. 选第 1 帧，跳到 [score.gd](score.gd) 的 `add_points()`，找到发信号的那一行。往上就能看到分数是在哪儿增加的。

## 关键代码

[score.gd](score.gd) 挂在 Score 上。`signal` 声明带整数参数的自定义信号，`emit` 是实际发出它的调用。

```gdscript
extends Node

signal changed_score(points: int)

var total := 0


func add_points() -> void:
	total += 3
	print("Score 累加后：", total)
	changed_score.emit(total)
```

Score 节点保存 `total`，先加 3 并打印，再通过 `changed_score` 信号发出新值。为什么调试器会停在另一个脚本里？挂在 Chapter 上的 [chapter.gd](chapter.gd) 在 `_ready()` 里建立两条连接。`$Rows/Action` 和 `$Score` 都从 Chapter 出发，分别找到按钮和计分节点。

```gdscript
$Rows/Action.pressed.connect($Score.add_points)
$Score.changed_score.connect(_show_score)
```

第一条让按钮按下时调用 Score 的方法，第二条把分数交给界面。这里使用默认的同步连接，所以 `_show_score` 暂停时，`add_points` 还在栈里。

```gdscript
func _show_score(points: int) -> void:
	$Rows/Result.text = str(points)
	print("界面显示：", points)
```

回到第 0 帧，点红点移除断点，点调试器的 **Continue** 继续运行。打开 **Output**，依次应看到「Score 累加后：3」和「界面显示：3」。如有运行错误，在 **Debugger → Errors** 展开报错查看位置。

## 小练习与自检

再点一次加分，在 **Scene → Remote** 选中 `root → Chapter → Score`。从目录进入时，Chapter 在 `root → Main → Content` 下。在 **Inspector → Members → Total** 检查分数，应该和界面一样都是 6。

点 **Stop**。在 `chapter.gd` 里把第二条连接改成 `$Score.changed_score.connect(_show_score, CONNECT_DEFERRED)`。重新设好同一断点，保存并重跑。点一次 **加分**，`points` 仍为 3，但 `add_points()` 已经返回，不会留在这次回调的调用栈里。`CONNECT_DEFERRED` 让 Godot 稍后处理回调。移除断点，点 **Continue**，停止后恢复默认连接并保存。

延伸阅读：[Godot 调试器](https://docs.godotengine.org/en/stable/tutorials/scripting/debug/debugger_panel.html)。

[上一节 · 00.8 资源与路径](../08_resources_and_paths/README.md) · [课程目录](../../../index.md) · [下一节 · 01 节点路径](../../tutorials/01_scene_tree/README.md)
