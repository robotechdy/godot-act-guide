# 00.5　挂上自定义脚本后，get_class() 返回什么？

在 Python 里你可能先看 `type(obj)`，在 Unity 里可能会查组件。Godot 的节点同时有原生类型和脚本提供的类型。要判断按钮是否属于某个脚本类型，该查哪一个？

## 对照两个按钮

本节 [chapter.tscn](chapter.tscn) 里的 A 和 B 都是 Button。只有 A 挂了 [counter.gd](counter.gd)。脚本只声明类型，排除点击逻辑的影响。

```gdscript
class_name PracticeCounter
extends Button
```

`extends Button` 指定脚本的基类。`class_name PracticeCounter` 把这个类型名注册给工程中的其他脚本使用。一个节点可直接挂一份脚本，A 本身就可以作为 PracticeCounter 使用。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/05_scripts_and_classes/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。直接读两个按钮上的类型结果，无需点击。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.5 脚本类型**，用底部的 **重置本节** 重来。

![A 和 B 的原生类型都是 Button，只有 A 满足 is PracticeCounter](../../../docs/screenshots/lab-05.png)

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。就绪时，它沿 `Rows/Counters` 下的两条相对路径找到 A 和 B，分别做两种检查。

```gdscript
extends PanelContainer


func _ready():
	for button in [$Rows/Counters/A, $Rows/Counters/B]:
		var native_type = button.get_class()
		var matches = button is PracticeCounter
		button.text = str(button.name, "    ", native_type, "\nis PracticeCounter    ", matches)
```

| 检查 | A | B | 用在什么地方 |
| --- | --- | --- | --- |
| `get_class()` | Button | Button | 记录 Godot 内置类型名 |
| `is PracticeCounter` | true | false | 判断能否按这个脚本类型访问对象 |

用 `get_class() == "PracticeCounter"` 会漏掉 A。`get_class()` 只报告内置类名，`class_name` 注册的类型可用 GDScript 的 `is` 检查。参见 [Object.get_class()](https://docs.godotengine.org/en/stable/classes/class_object.html#class-object-method-get-class)。

## 小练习与自检

点 **Stop**。在 [chapter.gd](chapter.gd) 里把 `button is PracticeCounter` 改成 `button is Button`，同步把输出字符串中的类型名改成 Button。保存后重新运行。两边都应显示 `true`，因为脚本类型仍然继承 Button。恢复这两处并保存。

[上一节 · 00.4 就绪顺序](../04_gdscript_basics/README.md) · [课程目录](../../../index.md) · [下一节 · 00.6 查找节点](../06_node_access/README.md)
