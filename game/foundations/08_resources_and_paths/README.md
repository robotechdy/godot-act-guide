# 00.8　资源与文件路径

## 目标

给同一个标签切换两份文字样式，找到它们在工程中的文件，再用 Output 找到游戏自己的用户目录。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/08_resources_and_paths/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。画面上应出现浅蓝色的 normal.tres 和资源路径。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.8 资源与路径**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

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

`.tscn` 保存场景的节点结构和资源引用，`.tres` 保存文本格式的资源数据，`.gd` 是 GDScript 源文件。本节 [chapter.gd](chapter.gd) 先在脚本加载时准备好默认样式：

```gdscript
const NORMAL := preload("res://game/foundations/08_resources_and_paths/normal.tres")
```

`preload` 要求路径在解析脚本时就能确定。启动时，`_ready()` 调用 `_apply_style(NORMAL)`。为了在 Output 显示当前用户目录，它还执行这一行：

```gdscript
print("用户目录：", ProjectSettings.globalize_path("user://"))
```

点按钮时，`_switch_style()` 翻转布尔变量。进入高亮分支时才调用 `load`：

```gdscript
highlighted = not highlighted
if highlighted:
	var path := "res://game/foundations/08_resources_and_paths/highlight.tres"
	_apply_style(load(path) as LabelSettings)
else:
	_apply_style(NORMAL)
```

`load` 可以接收运行时才确定的路径，执行到这里时同步加载。对同一个路径重复调用，可能取得缓存里的同一份资源。`as LabelSettings` 指明代码需要的资源类型。这里两份文件都随工程提供。

```gdscript
func _apply_style(settings: LabelSettings) -> void:
	$Rows/Result.label_settings = settings
	$Rows/Result.text = settings.resource_path.get_file()
	$Rows/Path.text = settings.resource_path
```

Result 始终是同一个标签。第一行替换它使用的样式，第二行提取文件名，第三行把完整路径显示在下方。

## 小练习与自检

直接运行时打开 **Scene → Remote**，找到 `root → Chapter → Rows → Result`。从目录运行时先展开 `root → Main → Content`。反复切换样式，Rows 下应始终只有一个 Result。对比上下两行，文件名应该和完整路径的末尾一致。

延伸阅读：[Godot 资源](https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html)。

[上一节 · 00.7 导出属性](../07_editor_integration/README.md) · [课程目录](../../../index.md) · [下一节 · 00.9 断点调试](../09_debugging_basics/README.md)
