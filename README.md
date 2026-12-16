# Godot ACT Guide

给熟悉 Python 和 Unity 3D、准备在 Godot 中做 3D 动作游戏的开发者。每节用一个能运行的场景验证一条引擎规则。

**初次打开 Godot**，建议从这四步开始。

1. [00.1 认识编辑器](game/foundations/01_editor_overview/README.md)　对照 Local 和 Remote，确定改的是哪份场景。
2. [00.2 相对节点路径](game/foundations/02_object_model/README.md)　把 `$Rows/Result.text` 拆成查找起点、节点路径和属性。
3. [00.3 实例化与入树](game/foundations/03_scene_and_node/README.md)　看清创建实例与加入运行树的边界。
4. [00.4 就绪顺序](game/foundations/04_gdscript_basics/README.md)　根据日志判断何时能读取子节点初始化后的值。

**已经在做项目**，可以直接查[导出属性](game/foundations/07_editor_integration/README.md)、[复用节点时的回调](game/tutorials/04_callbacks/README.md)或[信号调试](game/foundations/09_debugging_basics/README.md)。

[课程目录 · 9 节基础实验和 8 节节点与脚本实验](index.md) · [编辑器操作](docs/editor.md) · [Unity 概念对照](docs/unity.md) · [后续计划](docs/roadmap.md)

## 打开工程

使用 Godot 4.8 stable 标准版。安装了 `just` 和 `godot` 时，在项目根目录运行以下命令。

```bash
just check
just editor
```

`just check` 核对[引擎版本](.godot-version) `4.8.stable.official.6b1d9928d`。可以用 `GODOT_BIN="/path/to/Godot" just editor` 指定程序。没有 just 时，直接用 Godot 打开 [project.godot](project.godot)。

## 在目录选课

点 **Run Project** 打开课程目录，默认选中 **Part 0 · 基础知识**。点 **00.1 认识编辑器**，画面会显示「正在运行」。在编辑器的 **Scene → Remote** 展开 `root → Main → Content → Chapter → Rows`，选中 Message，在 **Inspector** 里查看 **Text**。点 **返回目录** 可以切换分组。

![课程目录的两个分组与 9 节基础实验](docs/screenshots/lab-menu.png)

## 单独运行和从目录运行有何区别？

先点 **Stop**。下面用节点与脚本组的 **01 节点路径** 做对比。

在 Godot 编辑器右上角的工具栏中，把鼠标停在按钮上就能看到命令名。

1. 在 FileSystem 中双击 [01 的 chapter.tscn](game/tutorials/01_scene_tree/chapter.tscn)，点 **Run Current Scene**（运行当前场景），记下画面里的路径。
2. 点 **Stop**（停止），再点 **Run Project**（运行项目）打开课程目录。切到 **01–08 · 节点与脚本**，点 **01 节点路径**，看看路径多了哪两层。
3. 对照[节点路径说明](game/tutorials/01_scene_tree/README.md)读代码，做一次小改动，再运行验证。

从目录进入时，**重置本节** 会重新创建当前场景，**返回目录** 可以换课。独立运行本节时，停止再运行就能重置。两种方式都会保留已保存的文件修改。

首次打开工程时，等编辑器完成导入，Godot 才能识别课程目录使用的 `ProjectEntry` 类型。想知道目录里的标题和场景在哪里配置，见 [00.7 导出属性与 Inspector](game/foundations/07_editor_integration/README.md)。

之后只想浏览课程时，可以在项目根目录运行 `just run`。要在 **Scene → Remote** 中看运行节点，请从编辑器启动。

## 怎样读关键代码

每节 README 的「关键代码」都摘录了实际脚本。读的时候，先找触发操作的函数，再看谁修改了数据、谁更新了画面。

例如[第 7 节](game/tutorials/07_composition/README.md)的 [chapter.gd](game/tutorials/07_composition/chapter.gd) 挂在 Chapter 上。点击「加一」后，它会调用下面的函数。

```gdscript
func _on_add_pressed() -> void:
	$State.increment()
	$Rows/Result.text = str($State.value)
```

第一行让 State 子节点把计数加一。第二行由界面主动读回新值，转成文字显示在 Result 标签上。[第 8 节](game/tutorials/08_signals/README.md)的按钮看起来一样，但改由 State 发信号，把新值交给界面。
