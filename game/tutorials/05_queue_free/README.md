# 05　节点已排队删除，还能通过有效性检查吗？

调用 `queue_free()` 后，同一帧的其他代码可能还会拿到 Actor。要防止它再次参与逻辑，需要区分「正等待删除」和「已经释放」。

**前置知识（按需查阅）**　[00.6 查找节点](../../foundations/06_node_access/README.md) · [03 移出与放回](../03_detach/README.md)

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/tutorials/05_queue_free/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。确认画面显示「等待释放」。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → 01–08 · 节点与脚本 → 05 释放节点**，用底部的 **重置本节** 重来。

1. 在 **Scene → Remote** 展开 **root → Chapter**，确认 Actor 在树里。从课程目录进入时，Chapter 在 **root → Main → Content** 下。
2. 点 **释放 Actor**。先比较「已排队」和「当前有效」，再等半秒看第二行。回到 Remote 检查 Actor。

![已排队和当前有效都是 true，半秒后有效性变为 false](../../../docs/screenshots/05-freed.png)

![释放后的 Remote 中，Chapter 下只剩 Rows](../../../docs/screenshots/05-remote.png)

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。就绪时连接按钮的 `pressed` 信号。点击后，`$Actor` 取得子节点引用，随后两次检查都使用这个引用。

```gdscript
extends PanelContainer


func _ready() -> void:
	$Rows/Release.pressed.connect(_on_release_pressed)


func _on_release_pressed() -> void:
	$Rows/Release.disabled = true
	var actor := $Actor

	# Godot 在帧末才释放节点，此时引用仍然有效。
	actor.queue_free()
	$Rows/Result.text = str("已排队    ", actor.is_queued_for_deletion())
	$Rows/Result.text += str("        当前有效    ", is_instance_valid(actor))

	# 等半秒是为了让读者看清两次检查的结果。
	await get_tree().create_timer(0.5).timeout
	$Rows/Result.text += str("\n半秒后再检查    ", is_instance_valid(actor))
```

| 时刻 | `is_queued_for_deletion()` | `is_instance_valid(actor)` |
| --- | --- | --- |
| 点击前 | false | true |
| 刚调用 `queue_free()` | true | true |
| 帧末删除完成后 | 已不能调用对象方法 | false |

`await` 等的是运行树计时器的 `timeout` 信号。半秒是为了在画面上分开两次采样。删除发生在帧末。与 Unity 的销毁对象判空习惯相比，这里应该先用 `is_instance_valid(actor)` 检查引用，再决定能不能调用它的方法。

## 小练习与自检

点 **Stop**，暂时注释掉 `actor.queue_free()`。保存重跑，按下按钮后应看到「已排队 false」「当前有效 true」，半秒后仍为 `true`。Remote 里也能找到 Actor。停止后恢复这一行并保存。

[上一节 · 04 入树回调](../04_callbacks/README.md) · [课程目录](../../../index.md) · [下一节 · 06 绑定回调参数](../06_script_state/README.md)
