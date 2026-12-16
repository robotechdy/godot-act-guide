# GDScript 速查　怎样读节点路径

这三个例子都用同一棵场景树，片段可以独立阅读。假设节点已就绪。

```text
Chapter
└── Rows
	└── Result  (Label)
```

## 1. `$` 是哪次方法调用？

脚本挂在 Chapter 上。下面两行写法等价，都会取得 Result 节点。

```gdscript
var short_form = $Rows/Result
var long_form = get_node("Rows/Result")
```

`$` 后写的是固定的节点路径。要在运行时使用变量里的路径，就调用 `get_node(path)`。写成 `$path` 会查找名字恰好叫 path 的子节点。

## 2. 挪了脚本，为什么原来的查找会失败？

假设把脚本从 Chapter 移到 Rows，节点树保持不变。在 Rows 的 `_ready()` 里写下面这行。

```gdscript
$Result.text = "从 Rows 写入"
```

Result 是 Rows 的直接子节点。原来的 `$Rows/Result` 会先去找 Rows 下面另一个名叫 Rows 的节点。若从 Result 反向查父节点，`get_node("..")` 得到 Rows。

## 3. 没找到节点时该用哪个方法？

脚本在 Chapter 上，场景允许没有可选的 DebugLabel。

```gdscript
var debug_label = get_node_or_null("Rows/DebugLabel")
if debug_label != null:
	debug_label.text = "调试中"
```

这棵树中没有 DebugLabel，因此跳过更新。只关心是否存在时用 `has_node(...)`。需要取回可选节点时用 `get_node_or_null(...)`。对缺了就无法正常工作的必需节点，用 `$Rows/Result` 可以让路径错误直接暴露在调试器里。

[返回 00.2](README.md) · [节点改名后，旧路径还能用吗？](../06_node_access/README.md)
