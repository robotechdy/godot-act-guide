# 04 入树回调

## 目标

分清每次入树都会调用的函数和默认只调用一次的函数。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，记下两个数字。连续点两次 **再次入树**。

## 预期现象

起初两个数字都是 1。每点一次，`_enter_tree()` 的次数加 1。最后读数为 3 和 1。

## 原理与代码

[chapter.gd](chapter.gd) 的 `_reenter()` 把同一个 Actor 移出再放回。[actor.gd](actor.gd) 用两个变量记录调用次数。每次入树都会执行 `_enter_tree()`，默认只有首次就绪时执行 `_ready()`。

## 小练习

在 `_reenter()` 的 `add_child(actor)` 前加一行 `actor.request_ready()`，让它下次入树时重新就绪。重新运行，点一次按钮，两个数字都应变成 2。

[课程目录](../../../index.md) · [下一节 · 释放节点](../05_queue_free/README.md)
