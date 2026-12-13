# Godot ACT Guide

给有 Unity 经验、准备学习 Godot 3D 动作游戏开发的人。会读变量和函数就能开始。

先从 [01 节点路径](game/tutorials/01_scene_tree/README.md) 学到 [05 释放节点](game/tutorials/05_queue_free/README.md)，看一个节点从创建到释放会经历什么。再从 [06 实例变量](game/tutorials/06_script_state/README.md) 学到 [08 信号通知](game/tutorials/08_signals/README.md)，用计数器练习拆分脚本职责。

[8 节课程目录](index.md) · [编辑器操作](docs/editor.md) · [Unity 概念对照](docs/unity.md) · [后续计划](docs/roadmap.md)

## 打开工程

使用 Godot 4.8 stable 标准版。安装了 `just` 和 `godot` 时，在项目根目录运行以下命令。

```bash
just check
just editor
```

`just check` 核对[引擎版本](.godot-version) `4.8.stable.official.6b1d9928d`。可以用 `GODOT_BIN="/path/to/Godot" just editor` 指定程序。没有 just 时，直接用 Godot 打开 [project.godot](project.godot)。

## 运行第一节

1. 在 FileSystem 中双击 [01 的 chapter.tscn](game/tutorials/01_scene_tree/chapter.tscn)，按 **F6** 运行本节，记下画面里的路径。
2. 停止运行，按 **F5** 打开课程目录。点 **01 节点路径**，看看路径多了哪两层。
3. 对照[第一节说明](game/tutorials/01_scene_tree/README.md)读代码，做一次小改动，再运行验证。

从目录进入时，**重置本节** 会重新创建当前场景，**返回目录** 可以换课。F6 独立运行时，停止再运行就能重置。两种方式都会保留已保存的文件修改。

只想浏览课程时，运行 `just run`。要在 **Scene → Remote** 中看运行节点，请从编辑器启动。

## 怎样读示例代码

从每节「原理与代码」里的脚本链接开始。先看 `_ready()` 做了哪些准备。遇到 `pressed.connect(...)`，就去读括号里的函数，看看点击后哪个值变了、哪一行更新了画面。

例如[第 7 节](game/tutorials/07_composition/chapter.gd)的 `_on_add_pressed()` 只有两行。第一行让 State 加一，第二行读回结果。再看[第 8 节](game/tutorials/08_signals/chapter.gd)，找出谁把新值交给界面。
