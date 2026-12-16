# 00.8　从运行中的 Label 追到它引用的资源

一个 Label 可以多次替换样式而不换节点。给定运行中的这个标签，怎样确定它现在使用哪个 `.tres` 文件？

**先分清两种路径。** `$Rows/Result` 在节点树里找 Label。`res://` 从工程根目录找资源文件。一个是节点位置，一个是资源来源。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/08_resources_and_paths/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。先记录浅蓝色文字下方的完整资源路径。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.8 资源与路径**，用底部的 **重置本节** 重来。

## 换一次样式，看什么变了

1. 点 **切换样式**。文字变成金色，字号增大，画面显示 `highlight.tres`。再次点击恢复 `normal.tres`。
2. 在编辑器底部打开 **Output**。找到「用户目录」这一行。脚本在启动时打印本机上的实际路径，没有创建存档。
3. 在 FileSystem 找到本节的 [normal.tres](normal.tres) 和 [highlight.tres](highlight.tres)，分别双击查看 Inspector。两份 `LabelSettings` 的字体大小分别为 34、48。

![切换后用金色大字显示 highlight.tres，下面是对应的 res 路径](../../../docs/screenshots/lab-08.png)

| 路径 | 指向哪里 | 本节如何验证 |
| --- | --- | --- |
| `res://` | 工程资源，从 `project.godot` 所在目录开始 | 画面显示当前样式文件的路径 |
| `user://` | 当前用户的应用数据目录，适合保存游戏进度和设置 | 看 Output 打印的完整路径 |
| `/root` | 正在运行的节点树 | 直接运行时，标签位于 `/root/Chapter/Rows/Result` |

工程导出后，`res://` 中的文件可能被打包。要写存档时可以用 `user://save.json`。它是示例文件名。更多细节见 [Godot 数据路径](https://docs.godotengine.org/en/stable/tutorials/io/data_paths.html)。

## 关键代码

`.tscn` 保存场景的节点结构和资源引用，`.tres` 保存文本格式的资源数据，`.gd` 是 GDScript 源文件。[chapter.gd](chapter.gd) 挂在 Chapter 上。脚本加载时先准备好默认样式。

```gdscript
const NORMAL := preload("res://game/foundations/08_resources_and_paths/normal.tres")
```

`preload` 要求路径在解析脚本时就能确定。启动时，`_ready()` 调用 `_apply_style(NORMAL)`。`$Rows/Action.pressed.connect(_switch_style)` 让按钮每次点击时调用切换函数。下面这一行只负责在 Output 打印用户目录。

```gdscript
print("用户目录：", ProjectSettings.globalize_path("user://"))
```

点击时，`_switch_style()` 只在切换到高亮样式时调用 `load`。`as LabelSettings` 把加载结果当作标签样式使用。

```gdscript
highlighted = not highlighted
if highlighted:
	var path := "res://game/foundations/08_resources_and_paths/highlight.tres"
	_apply_style(load(path) as LabelSettings)
else:
	_apply_style(NORMAL)
```

`load` 接受运行时才确定的路径，执行时同步加载。重新调用可能命中资源缓存。这里把同一份 `settings` 交给标签，同时读出它的 `resource_path`。

```gdscript
func _apply_style(settings: LabelSettings) -> void:
	$Rows/Result.label_settings = settings
	$Rows/Result.text = settings.resource_path.get_file()
	$Rows/Path.text = settings.resource_path
```

Result 始终是同一个标签。第一行替换它使用的样式，第二行提取文件名，第三行把完整路径显示在下方。

## 小练习与自检

直接运行时打开 **Scene → Remote**，找到 `root → Chapter → Rows → Result`。从目录运行时先展开 `root → Main → Content`。反复切换样式，Rows 下应始终只有一个 Result。对比上下两行，文件名应该和完整路径的末尾一致。

[Godot 资源](https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html) · [资源的寿命和弱引用](../02_object_model/RESOURCES.md)

[上一节 · 00.7 导出属性](../07_editor_integration/README.md) · [课程目录](../../../index.md) · [下一节 · 00.9 断点调试](../09_debugging_basics/README.md)
