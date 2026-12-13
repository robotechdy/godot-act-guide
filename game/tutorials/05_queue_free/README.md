# 05 释放节点

## 目标

判断调用 `queue_free()` 后，节点引用何时失效。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，点 **释放 Actor**，等第二行出现。

## 预期现象

立即检查得到 `true`，半秒后得到 `false`。此时引用已经失效。

## 原理与代码

[chapter.gd](chapter.gd) 的 `_on_release_pressed()` 调用 `actor.queue_free()`，Godot 在帧末释放节点。两次 `is_instance_valid(actor)` 都检查同一个引用。中间的 `await` 让第二次检查晚半秒执行，方便看清两行结果。

## 小练习

在 `actor.queue_free()` 行首加 `#`，暂时跳过释放。重新运行并点击按钮，两次检查都应得到 `true`。

[课程目录](../../../index.md) · [下一节 · 实例变量](../06_script_state/README.md)
