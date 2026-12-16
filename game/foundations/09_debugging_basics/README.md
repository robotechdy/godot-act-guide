# 00.9　调试：从断点追到调用者

## 目标

在界面更新前暂停程序，找出按钮一次加 3 分的代码。用调用栈、输出和运行节点交叉核对结果。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/09_debugging_basics/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。游戏起始分数为 0。先点一次 **加分**，看到 3 后点 **Stop**。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.9 断点调试**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

![一次加分后界面显示 3](../../../docs/screenshots/lab-09.png)

### 让程序停在显示分数之前

1. 在 **Scene** 面板点击根节点 Chapter 右侧的脚本图标，打开 [chapter.gd](chapter.gd)。找到 `_show_score` 里的 `$Rows/Result.text = str(points)`。
2. 点击该行行号左侧的空白处，出现红点就是设置好了断点。确认选中的是本节场景，再点 **Run Current Scene**。
3. 点一次 **加分**。编辑器应停在赋值这一行。此时分数已传进来，当前行尚未执行。游戏可能暂时不响应，这是暂停时的正常现象。

![赋值行左侧的红点和执行箭头](../../../docs/screenshots/foundations-breakpoint.png)

### 从接收者找到发送者

打开底部 **Debugger → Stack Trace**。调用栈记录当前还没返回的函数。每一层称为一个栈帧。选中不同的帧，编辑器就会显示对应的代码和变量。

![第 0 帧的 Locals 里 points 是 3，下面还有第 1 帧](../../../docs/screenshots/foundations-stack.png)

1. 在 **Stack Frames** 选第 0 帧，即当前的 `_show_score`。在 **Locals** 里找到参数 `points`，第一次点击应为 3。
2. 选第 1 帧，跳到 [score.gd](score.gd) 的 `add_points()`，找到发信号的那一行。往上就能看到分数是在哪儿增加的。

## 关键代码

```gdscript
func add_points() -> void:
	total += 3
	print("Score 累加后：", total)
	changed_score.emit(total)
```

Score 节点保存 `total`，先加 3 并打印，再通过 `changed_score` 信号发出新值。为什么调试器会停在另一个脚本里？Chapter 在 `_ready()` 里建立了两条连接：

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

想排查界面没更新的情况，可以停止运行，暂时用 `#` 注释掉 `changed_score.emit(total)`，保存并重开。点一次加分，第一条日志出现，第二条消失，界面仍为 0。恢复这一行并保存，确认断点已清除。

延伸阅读：[Godot 调试器](https://docs.godotengine.org/en/stable/tutorials/scripting/debug/debugger_panel.html)。

[上一节 · 00.8 资源与路径](../08_resources_and_paths/README.md) · [课程目录](../../../index.md) · [开始 01 节点路径](../../tutorials/01_scene_tree/README.md)
