# 00.4　给 C# 开发者的 GDScript 入门

## 目标

读懂一段 GDScript，预测循环的结果。分数是 3、5、8，只累加达到门槛的分数。门槛为 5 时，5 本身算不算？

## 启动本节实验

1. 用 Godot 4.8 stable 标准版打开 **Godot ACT Guide**。第一次使用时，在项目管理器点 **Import**，选择仓库根目录的 [project.godot](../../../project.godot)，导入并等文件扫描结束。
2. 在左下角 **FileSystem** 双击 [chapter.tscn](chapter.tscn)，完整路径是 `res://game/foundations/04_gdscript_basics/chapter.tscn`。
3. 确认顶部选中了本节场景，点右上角 **Run Current Scene**（图中第 4 个按钮）。初始门槛是 5，总分是 13。

![Godot 工具栏，第 1 个按钮运行项目，第 3 个停止，第 4 个运行当前场景](../../../docs/screenshots/run-toolbar.png)

**重新开始**　点 **Stop**，再点 **Run Current Scene**。也可以先停止，点 **Run Project → Part 0 · 基础知识 → 00.4 GDScript 入门**，再用底部的 **重置本节** 或 **返回目录**。重置只重新创建场景，已保存的文件改动会保留。

## 操作与预期现象

![分数 3、5、8，门槛 5，总分 13](../../../docs/screenshots/lab-04.png)

点 **切换门槛**，门槛变成 8。再点一次切回 5。每次都从 0 重新累加。

| 门槛 | 读到 3 后 | 读到 5 后 | 读到 8 后 |
| --- | --- | --- | --- |
| 5 | 0 | 5 | 13 |
| 8 | 0 | 0 | 8 |

## 关键代码

在 Scene 里点根节点 Chapter 旁边的脚本图标，打开 [chapter.gd](chapter.gd)。先看计算总分的函数：

```gdscript
func total_at_least(scores: Array[int], minimum: int) -> int:
	var total := 0
	for score in scores:
		if score >= minimum:
			total += score
	return total
```

- `func` 定义函数。参数名在前、类型在后。`scores: Array[int]` 是整数数组，`minimum: int` 是整数。`-> int` 表示返回整数，`-> void` 表示没有返回值。
- 函数声明、循环和条件行末尾的冒号表示接下来是一个代码块。下一行多缩进一级，相当于进入 C# 的一对花括号。`for score in scores` 依次取出每个分数。
- `if score >= minimum` 包含等于门槛的情况。条件成立时，`total += score` 才执行。
- `return total` 和 `for` 对齐，循环结束后才返回。如果它缩进到循环内部，函数可能只处理第一项就结束。

### 三种变量声明

| GDScript | 类型由谁决定 | 对照 C# |
| --- | --- | --- |
| `var count: int = 0` | 明确指定整数类型 | `int count = 0;` |
| `var count := 0` | 从初始值推断出静态类型 `int` | `var count = 0;` |
| `var count = 0` | 动态类型，之后可以赋成字符串 | 行为接近 `dynamic` |

`:=` 用来声明变量并推断类型，给已有变量重新赋值用 `=`。脚本开头的 `var threshold := 5` 是成员变量，两次点击之间会保留。函数里的 `total` 是局部变量，每次调用都会重新赋值为 0。

### 谁调用这个函数？

脚本的 `extends PanelContainer` 表示它扩展了 Chapter 这个面板。Godot 在场景就绪时调用 `_ready()`，首次显示总分，并把按钮按下信号连接到 `_switch_threshold`。点击后，`if/else` 在 5 和 8 之间切换，随后 `_show_total()` 执行：

```gdscript
var scores: Array[int] = [3, 5, 8]
var total := total_at_least(scores, threshold)
$Rows/Result.text = str("分数   ", scores, "        门槛   ", threshold, "        总分   ", total)
```

`$Rows/Result` 表示从 Chapter 沿着 Rows 找到 Result 标签。`str` 把数字和文字拼成一个字符串，赋给 `text` 后你就能看到结果。

## 小练习与自检

点 **Stop**，把比较符 `>=` 改成 `>`，保存后再运行。门槛为 5 时应得到 8，门槛为 8 时应得到 0。恢复 `>=` 并保存。

延伸阅读：[GDScript 语法](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)和[静态类型](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/static_typing.html)。

[上一节 · 00.3 场景与节点](../03_scene_and_node/README.md) · [课程目录](../../../index.md) · [下一节 · 00.5 脚本与实例](../05_scripts_and_classes/README.md)
