# 00.7　导出属性与 Inspector

## 目标

找出耐力从 5 开始的原因。区分脚本里的默认值、Inspector 中保存的值和游戏正在使用的值。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/07_editor_integration/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。初始耐力和当前耐力都应为 5。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.7 导出属性**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

点 **训练一次**，当前耐力降到 4，初始耐力保持 5。继续点击，降到 0 时按钮会变灰。重开本节，两个值又回到 5。

![训练一次，初始耐力仍为 5，当前耐力降到 4](../../../docs/screenshots/lab-07.png)

点 **Stop**，在 **Scene** 中选本节根节点 Chapter。在右侧 **Inspector** 的 `chapter.gd` 分组下找到 **Initial Stamina**。这里的 5 是当前场景保存的值。

![Chapter 的 Initial Stamina 属性在 Inspector 中显示 5](../../../docs/screenshots/lab-stamina.png)

## 关键代码

打开 [chapter.gd](chapter.gd)，看 `initial_stamina` 的声明。为什么脚本里明明写着 3，第一次运行却显示 5？

```gdscript
@export_range(1, 20) var initial_stamina: int = 3

var stamina: int


func _ready() -> void:
	stamina = initial_stamina
	$Rows/Action.pressed.connect(_train)
	_show_stamina()
```

1. **脚本默认值**　`@export` 让属性可以在 Inspector 配置并随场景保存。`@export_range(1, 20)` 还为编辑器指定了数值范围。这里默认是 3。
2. **场景保存值**　用文本编辑器打开 [chapter.tscn](chapter.tscn)，搜索 `initial_stamina = 5`。Godot 保存属性并在实例化时还原它，这个过程涉及序列化和反序列化。熟悉 Unity 的话，可以把它理解成场景里保存的序列化字段。
3. **运行时状态**　到 `_ready()` 时，场景已经把 5 写进 `initial_stamina`。脚本把这个整数复制到 `stamina`。点击时只改后者：

```gdscript
func _train() -> void:
	stamina -= 1
	_show_stamina()
```

`_show_stamina()` 更新画面，并根据 `stamina == 0` 禁用按钮。运行时的减少不会自动写回场景。

## 小练习与自检

停止后，在编辑中的 Chapter 上把 **Initial Stamina** 改成 7，保存场景并重新运行。第一次点击后应该看到 7 和 6。停止后把值改回 **5** 并保存。注意属性旁边的还原箭头会回到脚本默认值 3。

## 在真实课程目录里找一个例子

在 FileSystem 双击 [main.tscn](../../main/main.tscn)，选中 Main。**Foundations** 是基础课，**Entries** 是原有 8 节实验。展开 Entries 数组，再点索引 0 对应的资源，能找到「01 节点路径」。

| Main 上的两个导出数组 | Entries 的第一项 |
| --- | --- |
| ![Main 上的 Foundations 和 Entries](../../../docs/screenshots/foundations-entries.png) | ![第一项含标题、简介和场景](../../../docs/screenshots/foundations-entry.png) |

[main.gd](../../main/main.gd) 用 `@export var entries: Array[ProjectEntry] = []` 声明数组。默认数组为空，场景保存了填好的条目。[project_entry.gd](../../main/project_entry.gd) 用 `@export` 暴露标题和场景引用，用 `@export_multiline` 让简介可以分行编辑。这里 Scene 保存的是 `PackedScene`，选择课程时才会创建它的实例。

延伸阅读：[GDScript 导出属性](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_exports.html)。

[上一节 · 00.6 查找节点](../06_node_access/README.md) · [课程目录](../../../index.md) · [下一节 · 00.8 资源与路径](../08_resources_and_paths/README.md)
