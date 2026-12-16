# 00.6　节点改名后，哪种查找还能用？

[00.2](../02_object_model/README.md) 用相对路径找到节点，[00.4](../04_gdscript_basics/README.md) 讲了成员的初始化时机。这次让同一个 Actor 改名，比较**重新解析路径**与**使用先前保存的节点引用**。

## 启动本节实验

工程还没打开时，在 Godot 4.8 项目管理器点 **Import**，选择 [project.godot](../../../project.godot) 并打开。

1. 在 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/06_node_access/chapter.tscn`。
2. 确认顶部选中了本节场景，点 **Run Current Scene**（下图第 4 个按钮）。确认查找结果是 Actor，第二行路径以 `/Actor` 结尾。

![从左数第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

点 **Stop** 再运行即可重试。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.6 查找节点**，用底部的 **重置本节** 重来。

## 对比路径查询和已保存的引用

1. 点 **切换名字**。第一行变为 `null`，第二行以 `/Hero` 结尾。
2. 在 **Scene → Remote** 展开 **root → Chapter → Hero**，确认 Marker 仍在。从目录进入时，先展开 **root → Main → Content** 再找 Chapter。
3. 再点一次，脚本还能把 Hero 改回 Actor。想一想，如果旧路径失效了，第二次点击靠什么找到它？

![按原路径找不到 Actor，保存的引用读到当前路径 Hero](../../../docs/screenshots/lab-06.png)

## 关键代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。`$Actor` 等价于 `get_node("Actor")`，从 Chapter 找直接子节点。`@onready` 将这个查找推迟到 Chapter 即将执行 `_ready()` 时，把找到的 Node 存进 `actor`。`: Node` 标注保存的对象类型。`-> void` 表示回调没有返回值。

```gdscript
@onready var actor: Node = $Actor


func _ready() -> void:
	$Rows/Action.pressed.connect(_rename_actor)
	_show_paths()
```

这里首次用到 Godot 的按钮连接。`$Rows/Action` 找到按钮，`pressed` 是该按钮发出的信号。`connect(_rename_actor)` 登记一个可调用对象（Callable），以后按下时才执行。下一行 `_show_paths()` 带括号，立即显示初始值。

```gdscript
func _rename_actor() -> void:
	actor.name = "Hero" if actor.name == "Actor" else "Actor"
	_show_paths()


func _show_paths() -> void:
	var found := get_node_or_null("Actor")
	var lookup := str(found.name) if found != null else "null"
	$Rows/Result.text = str("查找 Actor    ", lookup, "\n保存的引用    ", actor.get_path())
```

`:=` 让 GDScript 从初值推断静态类型。`get_node_or_null` 每次都重新查，路径不存在时返回 `null`。如果改用 `$Actor`，缺失路径会报错。`actor.get_path()` 则从已保存的对象读取当前绝对路径。

```text
查找方式                    改名前           改名后
从 Chapter 解析 "Actor"     找到 Actor       null
读取 actor.get_path()       …/Actor          …/Hero
```

已保存的引用能跨越改名，但节点释放后仍会失效。需要跨越释放时机时用 `is_instance_valid(actor)` 检查。

## 小练习与自检

点 **Stop**，把 `get_node_or_null("Actor")` 改成 `get_node_or_null("Hero")`，同步把显示文字中的「查找 Actor」换成「查找 Hero」。保存重跑，观察第一行。启动时是 `null`，点一次后变成 Hero。第二行仍能跟随节点改名。点 **Stop**，恢复查找路径和显示文字并保存。

[上一节 · 00.5 脚本类型](../05_scripts_and_classes/README.md) · [课程目录](../../../index.md) · [下一节 · 00.7 导出属性](../07_editor_integration/README.md)
