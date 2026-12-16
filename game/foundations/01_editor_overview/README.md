# 00.1　先确认你在改哪份场景

熟悉 Unity 的 Hierarchy，可以先找 Godot 左侧的 **Scene**。运行时它有两棵树可选。**Local** 是编辑器里打开的场景，**Remote** 是游戏进程中的节点树。两棵树里都能找到名叫 Message 的节点。

## 启动本节实验

如果还没打开工程，在 Godot 4.8 的项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)。它在 `res://game/foundations/01_editor_overview/chapter.tscn`。
2. 在 **Scene** 展开 **Chapter → Rows**，点 **Message**。它是显示文字的 Label 节点，右侧 **Inspector → Text** 显示「等待启动」。
3. 点 **Run Current Scene**（下图第 4 个按钮）。游戏里出现「正在运行」。预测一下，回到编辑器看 Message，哪棵树的 Text 会变？

![运行当前场景是带播放三角的场记板](../../../docs/screenshots/run-toolbar.png)

![游戏画面中的 Message 显示正在运行](../../../docs/screenshots/lab-01.png)

## Local 和 Remote 差在哪儿？

保持游戏运行，回到编辑器。切换 **Scene** 顶部的两个标签，分别选中 **Message**，对照右侧的 **Text**。

| Local · 你正在编辑的场景 | Remote · 游戏正在运行的场景 |
| --- | --- |
| 展开 Chapter → Rows | 展开 root → Chapter → Rows |
| ![在 Local 选中 Message](../../../docs/screenshots/foundations-local.png) | ![在 Remote 选中 Message](../../../docs/screenshots/lab-remote.png) |
| ![Local 的 Text 是等待启动](../../../docs/screenshots/lab-text-local.png) | ![Remote 的 Text 是正在运行](../../../docs/screenshots/lab-text-remote.png) |

游戏使用场景实例。改运行实例不会自动写回 `chapter.tscn`。这也解释了为什么游戏里界面已经更新，Local 的 Inspector 仍保留原值。

```text
编辑中的 Message（Local）     Text = 等待启动
       │ 运行场景，创建实例
       ▼
运行中的 Message（Remote）    Text = 等待启动
       │ Godot 调用 _ready()
       ▼
运行中的 Message（Remote）    Text = 正在运行
```

## 关键代码

点 **Stop**（第 3 个按钮），在 Scene 点 Message 旁的脚本图标打开 [chapter.gd](chapter.gd)。

```gdscript
extends Label


func _ready():
	text = "正在运行"
```

- **谁在执行？** 脚本挂在 Message 上，`extends Label` 让它直接扩展这个 Label。`text` 就是当前节点的 `self.text`。不需要再取一次组件。
- **谁调用它？** 游戏把这份场景放进运行树。Message 就绪时，Godot 自动调用 `_ready()`。这是引擎约定的回调名，随便给普通函数加下划线不会产生这个行为。
- **从哪看结果？** 选 Remote 里的 Message 看运行属性。切回 Local，看到的是正在编辑的初值。

## 小练习与自检

再点 **Run Current Scene**，在 **Remote** 中选 Message，给 **Text** 写入「临时改动」并确认。游戏画面应当跟着变。点 **Stop**，确认 Local 仍是「等待启动」。再运行，`_ready()` 又会写入「正在运行」。

也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.1 认识编辑器**。这次 Remote 要先展开 **root → Main → Content** 才能看到 Chapter。底部 **重置本节** 会重建运行实例。

[编辑器操作速查](../../../docs/editor.md)

[课程目录](../../../index.md) · [下一节 · 00.2 相对节点路径](../02_object_model/README.md)
