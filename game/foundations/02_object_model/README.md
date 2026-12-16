# 00.2　`$Rows/Result` 从哪里开始找？

**同一条路径 `"Result"`，从 Chapter 查和从 Rows 查，结果一样吗？**

[00.1](../01_editor_overview/README.md) 把脚本挂在标签自己身上。这次 [chapter.gd](chapter.gd) 挂在 **Chapter** 上，目标是下面的 Result。打开本节场景时，可以在 **Scene** 里对照这棵树。

```text
Chapter                 ← 脚本在这里
└── Rows
	├── Title
	├── Question
	├── Result          ← 要更新的 Label
	└── Hint
```

## 先分开读路径和属性

- `$Rows` 是 `get_node("Rows")` 的简写。从当前节点 Chapter 出发，按节点名找直接子节点 Rows。
- `$Rows/Result` 等价于 `get_node("Rows/Result")`。斜线分隔路径中的两段节点名。
- `$Rows/Result.text` 在点号前结束查找。`text` 是找到的 Label 的属性。

`has_node(path)` 只判断路径能否解析，适合试探可能不存在的路径。它从调用这个方法的节点出发。单写 `"Result"` 不会递归搜索所有后代。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/02_object_model/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。比较画面上两行的起点和结果。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.2 相对节点路径**，用底部的 **重置本节** 重来。

![同一条 Result 路径从 Chapter 查为 false，从 Rows 查为 true](../../../docs/screenshots/lab-02.png)

## 关键代码

Chapter 是一个面板节点，所以脚本用 `extends PanelContainer`。Godot 在它就绪时调用 `_ready()`。

```gdscript
extends PanelContainer


func _ready():
	var from_chapter = has_node("Result")
	var from_rows = $Rows.has_node("Result")
	$Rows/Result.text = str("Chapter → Result    ", from_chapter, "\nRows → Result    ", from_rows)
```

`_ready()` 里的第一行省略了 `self.`，等价于 `self.has_node("Result")`。Chapter 下面只有 Rows 这一个直接子节点，所以是 `false`。第二行的接收者是 `$Rows`，它下面确实有 Result，所以是 `true`。最后用 `str(...)` 拼出两行文字，写到同一个 Result。

**排查 Node not found 时，先定位调用者，再从它开始逐段核对名字和大小写。** 当前在 Scene 面板选中了谁，不会改变查找起点。

## 小练习与自检

点 **Stop**，把 `from_chapter` 那一行的 `has_node("Result")` 改成 `has_node("Rows/Result")`，保留第二行。保存并点 **Run Current Scene**，两行都应显示 `true`。两次走的路径不同，终点相同。恢复原路径并保存。

[再看三个独立例子 · 简写、换起点、可选节点](GDSCRIPT.md)

[上一节 · 00.1 认识编辑器](../01_editor_overview/README.md) · [课程目录](../../../index.md) · [下一节 · 00.3 实例化与入树](../03_scene_and_node/README.md)
