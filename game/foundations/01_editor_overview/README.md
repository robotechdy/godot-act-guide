# 00.1　认识编辑器

**这一节只做一件事**　找到同一段文字，看看运行前后有什么变化。

## 前置知识

不用先学 GDScript。只要知道以下三个词，就可以跟着做。

- **场景**（`.tscn`）是你要打开的文件。
- **节点**是场景里的一个对象。左侧 **Scene** 面板列出这些对象，类似 Unity 的 Hierarchy。
- **Label** 是显示文字的节点。本节的 Label 叫 **Message**。选中它，右侧 **Inspector** 里的 **Text** 就是它显示的文字。

## 启动本节实验

如果还没打开工程，在 Godot 4.8 的项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在左下角 **FileSystem** 双击本节的 [chapter.tscn](chapter.tscn)。它在 `res://game/foundations/01_editor_overview/chapter.tscn`。
2. 在左侧 **Scene** 展开 **Chapter → Rows**，点 **Message**。看右侧 **Inspector → Text**，应该是「等待启动」。
3. 点右上角 **Run Current Scene**（下图第 4 个按钮）。游戏里显示的文字变成了「正在运行」。

![运行当前场景是带播放三角的场记板](../../../docs/screenshots/run-toolbar.png)

![游戏画面中的 Message 显示正在运行](../../../docs/screenshots/lab-01.png)

## Local 和 Remote 差在哪儿？

保持游戏运行，回到编辑器。切换 **Scene** 顶部的两个标签，分别选中 **Message**，对照右侧的 **Text**。

| Local · 你正在编辑的场景 | Remote · 游戏正在运行的场景 |
| --- | --- |
| 展开 Chapter → Rows | 展开 root → Chapter → Rows |
| ![在 Local 选中 Message](../../../docs/screenshots/foundations-local.png) | ![在 Remote 选中 Message](../../../docs/screenshots/lab-remote.png) |
| ![Local 的 Text 是等待启动](../../../docs/screenshots/lab-text-local.png) | ![Remote 的 Text 是正在运行](../../../docs/screenshots/lab-text-remote.png) |

游戏运行时用的是场景的一份副本。脚本改了副本里的文字，编辑器里的原文还在。

如果你用 **Run Project** 从课程目录进入了本节，Remote 里要先展开 **root → Main → Content**，再找 **Chapter**。

## 关键代码

点 **Stop**（工具栏第 3 个按钮）。在 **Scene** 里点 **Message** 右边的脚本图标，打开 [chapter.gd](chapter.gd)。下面就是完整脚本。

```gdscript
extends Label


func _ready():
	text = "正在运行"
```

- `extends Label` 表示这段脚本扩展了一个文字标签。脚本挂在 Message 上，所以可以直接修改它的属性。
- `func` 用来定义函数。`_ready()` 是 Godot 约定的函数名。Message 准备好时，Godot 会自动调用它。
- 冒号下面缩进的那一行是函数要做的事。`=` 把右边的文字赋给左边的 `text`，也就是刚才在 Inspector 里看到的 **Text**。

## 小练习与自检

把脚本里的「正在运行」换成「你好」，保存后再点 **Run Current Scene**。Remote 应该显示「你好」，Local 仍然显示「等待启动」。点 **Stop**，把脚本改回去并保存。

[编辑器速查](../../../docs/editor.md) · [课程目录](../../../index.md) · [下一节 · 00.2 对象模型](../02_object_model/README.md)
