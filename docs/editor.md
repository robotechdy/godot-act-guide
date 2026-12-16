# 用编辑器观察节点

第一次打开工程可跟着 [00.1 认识编辑器](../game/foundations/01_editor_overview/README.md) 对照截图操作。要暂停程序检查变量，见 [00.9 断点与调用栈](../game/foundations/09_debugging_basics/README.md)。

## 选对运行方式

在编辑器右上角的工具栏中，把鼠标停在按钮上就能看到命令名。要换一种启动方式，先点 **Stop** 停止运行。

| 想做什么 | 点哪个按钮 | 结果 |
| --- | --- | --- |
| 直接运行本节 | **Run Current Scene**（运行当前场景） | 启动顶部选中的场景，学习时选本节的 `chapter.tscn` |
| 从目录选课 | **Run Project**（运行项目） | 打开[课程目录](../game/main/main.tscn)，在「Part 0 · 基础知识」与「01–08 · 节点与脚本」之间切换 |
| 停止运行 | **Stop**（停止） | 结束当前运行 |

## 在哪儿看运行结果

以[第 2 节](../game/tutorials/02_instances/README.md)为例。打开本节的 `chapter.tscn`，点 **Run Current Scene**。回到同一个编辑器，在 **Scene** 面板切到 **Remote**。展开 Chapter 下的 A 和 B，选中节点后，在 **Inspector** 查看它的属性。

切回 **Local**，看到的是正在编辑的场景。A 和 B 由脚本在运行时创建，Local 里看不到它们。切换顶部场景标签只会改变编辑对象，正在运行的场景保持原样。

## 场景标签和脚本文档

![上排选中 09_debugging_basics 的场景，下排选中 Script 视图](screenshots/foundations-tabs.png)

顶部标签选择场景。2D 和 3D 编辑当前场景，Script 的文档列表跨场景共享，Game 显示运行画面，Asset Store 打开资源商店。点 **Run Current Scene** 前请核对顶部场景名，即使 Script 里已经打开了正确的脚本。

工程启用了 [Scene Layout](../addons/scene_layout/plugin.cfg)。它把 Godot 4.8 的视图标签放在场景标签下方，并在本次会话中记住各场景选过的视图。可以在 **Project → Project Settings → Plugins** 中停用，课程仍能运行。

## 本机的 macOS 快捷键

以下是原开发机在 **Editor → Editor Settings → Shortcuts** 中的个人设置。它们不会随项目复制。

| 切换目标 | 本机下一个 / 上一个 | 默认下一个 / 上一个 |
| --- | --- | --- |
| Script 文档 | Ctrl+Tab / Ctrl+Shift+Tab | ⌘⇧. / ⌘⇧, |
| 场景标签 | ⌘⇧. / ⌘⇧, | Ctrl+Tab / Ctrl+Shift+Tab |

[返回课程目录](../index.md)
