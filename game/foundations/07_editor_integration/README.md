# 00.7　Inspector 的值什么时候覆盖脚本默认值？

Unity 的序列化字段在这里最接近 Godot 的导出属性。看 [chapter.gd](chapter.gd) 里的 `initial_stamina`，默认是 3。先预测本节启动后会显示几，再找出是谁写入了这个值。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/07_editor_integration/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。初始耐力和当前耐力都应为 5。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.7 导出属性**，用底部的 **重置本节** 重来。

## 操作与预期现象

点 **训练一次**，当前耐力降到 4，初始耐力保持 5。继续点击，降到 0 时按钮会变灰。重开本节，两个值又回到 5。

![训练一次，初始耐力仍为 5，当前耐力降到 4](../../../docs/screenshots/lab-07.png)

点 **Stop**，在 **Scene** 中选本节根节点 Chapter。在右侧 **Inspector** 的 `chapter.gd` 分组下找到 **Initial Stamina**。这里的 5 是当前场景保存的值。

![Chapter 的 Initial Stamina 属性在 Inspector 中显示 5](../../../docs/screenshots/lab-stamina.png)

## 关键代码

脚本挂在 Chapter 上。先按实际加载顺序对照这三处。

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
3. **运行时状态**　到 `_ready()` 时，场景已经把 5 写进 `initial_stamina`。脚本把这个整数复制到 `stamina`。`$Rows/Action` 找到训练按钮，`pressed.connect(_train)` 指定点击后只改后者。

```gdscript
func _train() -> void:
	stamina -= 1
	_show_stamina()
```

```text
脚本默认 3 → 场景实例化时覆盖为 5 → _ready() 复制到 stamina → 训练后 stamina 为 4
```

`_show_stamina()` 更新画面，并根据 `stamina == 0` 禁用按钮。运行时的减少不会自动写回场景。

## 小练习与自检

停止后，在编辑中的 Chapter 上把 **Initial Stamina** 改成 7，保存场景并重新运行。第一次点击后应该看到 7 和 6。停止后把值改回 **5** 并保存。注意属性旁边的还原箭头会回到脚本默认值 3。

## 选读 · 在真实课程目录里找同一种覆盖

在 FileSystem 双击 [main.tscn](../../main/main.tscn)，选中 Main。**Foundations** 是基础课，**Entries** 是节点与脚本组的 8 节实验。展开 Entries 数组，再点索引 0 对应的资源，能找到「01 节点路径」。

| Main 上的两个导出数组 | Entries 的第一项 |
| --- | --- |
| ![Main 上的 Foundations 和 Entries](../../../docs/screenshots/foundations-entries.png) | ![第一项含标题、简介和场景](../../../docs/screenshots/foundations-entry.png) |

[main.gd](../../main/main.gd) 用 `@export var entries: Array[ProjectEntry] = []` 声明数组。默认数组为空，场景保存了填好的条目。[project_entry.gd](../../main/project_entry.gd) 用 `@export` 暴露标题和场景引用，用 `@export_multiline` 让简介可以分行编辑。这里 Scene 保存的是 `PackedScene`，选择课程时才会创建它的实例。

延伸阅读：[GDScript 导出属性](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_exports.html)。

[上一节 · 00.6 查找节点](../06_node_access/README.md) · [课程目录](../../../index.md) · [下一节 · 00.8 资源与路径](../08_resources_and_paths/README.md)
