# 05 释放节点

## 目标

判断调用 `queue_free()` 后，节点引用何时失效。

**前置知识（按需查阅）**　[00.2 对象模型](../../foundations/02_object_model/README.md) · [00.6 查找节点与保存引用](../../foundations/06_node_access/README.md)

## 启动本节实验

1. 用 Godot 4.8 标准版打开 **Godot ACT Guide**。首次打开时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并打开。
2. 在左下角 **FileSystem** 中双击本节的 [chapter.tscn](chapter.tscn)：`res://game/tutorials/05_queue_free/chapter.tscn`。
3. 点右上角的 **Run Current Scene**（带播放三角的场记板，下图第 4 个按钮）。确认画面显示「等待释放」。

![Godot 运行工具栏：从左数第 1 个运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新运行**：点 **Stop**（第 3 个按钮），再点 **Run Current Scene**。

**从目录进入**：停止运行后点 **Run Project**（第 1 个按钮），切到 **01–08 · 节点与脚本**，选 **05 释放节点**。此时可点底部的 **重置本节** 重新开始。在 Remote 中，先展开 `root → Main → Content` 才能看到 `Chapter`。

## 操作

1. 保持游戏运行，在编辑器左侧点 **Scene → Remote**，展开 `Chapter`，确认它下面有 Actor。
2. 回到游戏点 **释放 Actor**。先看第一行，再等半秒看第二行。这里的 `true` 表示引用仍然有效，`false` 表示引用已失效。
3. 回到 **Remote**，检查 Actor 是否还在。按钮变灰后，要重试就重新运行本节。

## 预期现象

立即检查得到 `true`，半秒后得到 `false`。此时引用已经失效。

| 释放后的游戏画面 | 释放后的 Remote |
| --- | --- |
| ![立即检查为 true，半秒后检查为 false](../../../docs/screenshots/05-freed.png) | ![Chapter 下只剩 Rows，Actor 已消失](../../../docs/screenshots/05-remote.png) |

## 关键代码

[chapter.gd](chapter.gd) 在 `_ready()` 里把 **释放 Actor** 按钮的 `pressed` 信号连到 `_on_release_pressed()`。点击后，同一个函数分两次检查 Actor：

```gdscript
func _on_release_pressed() -> void:
	$Rows/Release.disabled = true
	var actor := $Actor

	actor.queue_free()
	$Rows/Result.text = str("调用后立即检查    ", is_instance_valid(actor))

	await get_tree().create_timer(0.5).timeout
	$Rows/Result.text += str("\n半秒后再检查    ", is_instance_valid(actor))
```

1. `disabled = true` 让按钮变灰，避免重复点击。`var actor := $Actor` 保存当前节点的引用，后面两次检查都用这个变量。
2. `actor.queue_free()` 把 Actor 排入删除队列。紧接着执行第一次 `is_instance_valid(actor)` 时，节点还没被释放，所以第一行显示 `true`。
3. `await` 暂停这个函数，游戏继续运行。Godot 在这一帧结束时释放 Actor。计时器在半秒后发出 `timeout` 信号，函数接着执行，用 `+=` 追加第二行结果 `false`。

**半秒是两次检查的间隔，不是 Actor 的存活时间。** 即使去掉计时器，`queue_free()` 仍然会安排在帧末释放节点。

## 小练习

点 **Stop**，在本节的 `chapter.gd` 中给 `actor.queue_free()` 这一行加上 `#`，暂时跳过释放。保存后重新运行并点击按钮，两次检查都应得到 `true`。练习后去掉 `#` 并保存。

[课程目录](../../../index.md) · [下一节 · 实例变量](../06_script_state/README.md)
