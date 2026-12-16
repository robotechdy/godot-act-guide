# 00.6　查找节点与保存引用

## 目标

把 Actor 改名为 Hero，用原来的路径再找一次。比较按名字查找和提前保存引用的区别。

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/06_node_access/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。第一行找到 Actor，第二行显示它的完整路径。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.6 查找节点**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

1. 点 **切换名字**。第一行变成 `null`，第二行路径以 `/Hero` 结尾。
2. 在 **Scene → Remote** 展开 `root → Chapter → Hero`，确认它仍然带着 Marker。从课程目录启动时，要先经过 `root → Main → Content` 才能找到 Chapter。
3. 再点一次 **切换名字**，原路径又能找到 Actor。

![改名后按 Actor 查找得到 null，原引用仍指向 Hero](../../../docs/screenshots/lab-06.png)

## 关键代码

打开 [chapter.gd](chapter.gd)。这份脚本挂在 Chapter 上，所以 `$Actor` 从 Chapter 开始查找。`@onready` 把成员初始化推迟到 Chapter 即将执行 `_ready()` 的时候。那时，场景里的子节点已经就绪。

```gdscript
@onready var actor: Node = $Actor
```

`actor` 保存第一次查到的对象。点击按钮时，代码直接修改这个对象的名字。条件表达式的含义是：当前叫 Actor 就换成 Hero，否则改回 Actor。

```gdscript
func _rename_actor() -> void:
	actor.name = "Hero" if actor.name == "Actor" else "Actor"
	_show_paths()
```

`_show_paths()` 每次都重新查找原名，同时读取已保存对象的当前路径：

```gdscript
var found := get_node_or_null("Actor")
var lookup := str(found.name) if found != null else "null"
$Rows/Result.text = str("查找 Actor    ", lookup, "\n保存的引用    ", actor.get_path())
```

原名消失时，`get_node_or_null` 返回空值。若改用 `$Actor` 或 `get_node("Actor")`，Godot 会报告节点找不到。变量 `actor` 仍然有效，所以第二次点击可以把原对象改回去。

## 路径速查

| 在 Chapter 上执行 | 含义 |
| --- | --- |
| `$Actor` | 等价于 `get_node("Actor")`，找直接子节点 |
| `$Actor/Marker` | 等价于 `get_node("Actor/Marker")`，向下找两层 |
| `actor.get_node("../Rows")` | 从保存的节点退回父节点，再找它的子节点 Rows |
| `actor.get_path()` | 取得节点此刻在运行树里的绝对路径 |

节点名区分大小写。`/root` 表示运行树的根窗口。使用绝对路径查找时，发起查找的节点需要已经入树。若对象可能被释放，先用 `is_instance_valid(actor)` 检查它是否存在，再用 `actor.is_inside_tree()` 判断是否还在树里。

## 小练习与自检

点 **Stop → Run Project → Part 0 · 基础知识 → 00.6 查找节点**。这次改名后应看到 `/root/Main/Content/Chapter/Hero`。绝对路径多了两层，但第一次 `$Actor` 仍能找到目标，因为它相对 Chapter 的位置没有改变。

[上一节 · 00.5 脚本与实例](../05_scripts_and_classes/README.md) · [课程目录](../../../index.md) · [下一节 · 00.7 导出属性](../07_editor_integration/README.md)
