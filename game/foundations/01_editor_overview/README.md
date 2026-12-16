# 00.1　认识编辑器

## 目标

亲手创建一个叫 Probe 的节点。像在 Unity 的 Hierarchy 里找对象一样，找到它，再解释为什么切到 Local 后它就不见了。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/01_editor_overview/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。画面会显示「等待创建节点」。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.1 认识编辑器**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

1. 在游戏画面里点 **创建 Probe**。直接运行时，画面显示 `/root/Chapter/Probe`。按钮变灰，避免重复创建。
2. 保持游戏运行，回到启动它的编辑器。在左边 **Scene** 面板选 **Remote**，展开 `root → Chapter`，选中 Probe。右侧 **Inspector** 显示这个节点的属性。从课程目录启动时，先展开 `root → Main → Content`，再找 Chapter。
3. 切到 **Local**，展开 Chapter。这里仅有 Rows。再展开 Rows，点 Question，在 Inspector 的 **Text** 中查看画面上的问题。

![点击后画面显示 /root/Chapter/Probe，按钮变灰](../../../docs/screenshots/lab-01.png)

| Local · 正在编辑的场景 | Remote · 正在运行的游戏 |
| --- | --- |
| ![Chapter 下面只有 Rows](../../../docs/screenshots/foundations-local.png) | ![Chapter 下面多了 Probe](../../../docs/screenshots/lab-remote.png) |

## 关键代码

点 Chapter 右侧的脚本图标，打开 [chapter.gd](chapter.gd)。场景就绪时，`_ready()` 用 `pressed.connect(_create_probe)` 指定按钮按下时执行的方法。

```gdscript
func _create_probe() -> void:
	var probe := Node.new()
	probe.name = "Probe"
	add_child(probe)
	$Rows/Result.text = str(probe.get_path())
	$Rows/Action.disabled = true
```

`Node.new()` 创建节点。`add_child(probe)` 把它挂到当前节点 Chapter 下。`get_path()` 读出它此刻在运行树里的位置，`str` 把路径转成文字，写进 Result 标签。整个过程没有改动磁盘上的场景文件。

## 编辑器速查

| 想看什么 | Godot 面板 | Unity 中的相近位置 |
| --- | --- | --- |
| 工程里的文件 | FileSystem，`res://` 从工程根目录开始 | Project |
| 节点之间的父子关系 | Scene，运行时可切换 Local / Remote | Hierarchy |
| 选中对象的属性 | Inspector | Inspector |
| 游戏画面 | Game 或独立窗口 | Game |
| 打印记录和运行错误 | Output 和 Debugger | Console 和调试器 |

![多场景示例，上排选中 09_debugging_basics，下排是 Script](../../../docs/screenshots/foundations-tabs.png)

多个场景同时打开时，上排标签决定 **Run Current Scene** 运行谁。下排选择 2D、3D、Script 或 Game 视图。图中选中的是调试课，即使此时正在阅读本节脚本，也要先点回 `01_editor_overview/chapter.tscn` 再运行。项目启用了 Scene Layout 插件，默认布局中这两排的位置可能不同。

## 小练习与自检

点 **Stop → Run Project → Part 0 · 基础知识 → 00.1 认识编辑器**，再创建 Probe。预期路径是 `/root/Main/Content/Chapter/Probe`。多出的 Main 和 Content 来自课程目录。点 **重置本节**，Remote 中的 Probe 会消失，按钮又能点了。

[打开工程](../../../README.md) · [课程目录](../../../index.md) · [下一节 · 00.2 对象模型](../02_object_model/README.md)
