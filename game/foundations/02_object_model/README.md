# 00.2　清空变量，节点还在吗？

**先猜一猜**　脚本给标签写上「我还在」，然后清空指向它的变量。游戏里还能看见这三个字吗？

## 前置知识

`Label` 是显示文字的节点。本节的标签叫 **Result**。在 [00.1](../01_editor_overview/README.md) 里，我们直接改了标签的 `text`。这次先让一个变量指向标签，再通过变量改文字。

想先看小例子，可以读 [GDScript 拆解](GDSCRIPT.md)。每个例子都能单独读，不用打开 Godot。

## 启动本节实验

如果还没打开工程，在 Godot 4.8 的项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，路径是 `res://game/foundations/02_object_model/chapter.tscn`。
2. 在 **Scene** 展开 **Chapter → Rows**，选中 **Result**。右侧 **Inspector → Text** 显示「等待启动」。
3. 点右上角 **Run Current Scene**（图中第 4 个按钮）。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

游戏里仍能看到「我还在」。回到编辑器，点 **Scene → Remote**，展开 **root → Chapter → Rows**。选中 **Result**，它的 **Text** 也是「我还在」。

![清空变量后，Result 仍显示「我还在」](../../../docs/screenshots/lab-02.png)

点 **Stop** 再运行就能重来。如果想从目录进入，先停止游戏，再点 **Run Project → Part 0 · 基础知识 → 00.2 对象模型**。这时 Remote 里的 Chapter 在 **root → Main → Content** 下，游戏底部有 **重置本节** 按钮。

## 关键代码

点 **Stop**，在 **Scene** 中点 **Result** 旁的脚本图标，打开 [chapter.gd](chapter.gd)。这就是完整脚本。

```gdscript
extends Label


func _ready():
	var label = self
	label.text = "我还在"
	label = null
```

`extends Label` 表示脚本扩展了一个标签。Result 准备好时，Godot 自动调用 `_ready()`，从上到下执行缩进的三行。

1. `var label = self` 新建变量 `label`。`self` 就是挂着脚本的 Result。现在变量指向这个节点，这种联系叫**引用**。
2. `label.text = "我还在"` 通过变量找到 Result，修改它的文字。
3. `label = null` 让变量不再指向任何对象。Result 仍然挂在 Rows 下，文字也保留着。

```text
                      变量                 场景中的节点
写完文字后            label ────────────→ Result「我还在」
执行 label = null 后  label 为空          Result「我还在」
```

**看等号左边。** 写 `label` 改的是变量，写 `label.text` 改的是节点上的文字。

## 小练习与自检

只把最后一行换成 `label.text = ""`。两个引号中间没有字符，表示空字符串。先猜一猜，画面上的文字和 Remote 里的 Result，哪个会消失？

保存后点 **Run Current Scene**。再到 **Scene → Remote** 里找 Result，检查它的 **Text**。

| 最后一行 | 游戏画面 | Remote 里的 Result |
| --- | --- | --- |
| `label = null` | 显示「我还在」 | 还在，Text 是「我还在」 |
| `label.text = ""` | 金色文字消失 | 还在，Text 为空 |

![练习结果，清空文字后金色的「我还在」消失](../../../docs/screenshots/lab-02-empty.png)

点 **Stop**，把最后一行改回 `label = null` 并保存。

本节验证的是节点。想知道清空变量后，资源会怎样，可以选读[资源的寿命](RESOURCES.md)。

[上一节 · 00.1 认识编辑器](../01_editor_overview/README.md) · [课程目录](../../../index.md) · [下一节 · 00.3 场景与节点](../03_scene_and_node/README.md)
