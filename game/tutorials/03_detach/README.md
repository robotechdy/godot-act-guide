# 03 移出与放回

## 目标

判断把节点移出场景树后，能否再用同一个实例。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，记下 ID。点 **移出**，再点 **放回**。

## 预期现象

位置从「树内」变成「树外」，再回到「树内」。三次显示的 ID 相同。

## 原理与代码

[chapter.gd](chapter.gd) 的 `_toggle()` 用 `remove_child(actor)` 断开父子关系。脚本保留了 `actor` 引用，所以可以用 `add_child(actor)` 放回原节点。若在树外结束本节，`_exit_tree()` 会清理它。

## 小练习

在 `remove_child(actor)` 后加一行 `actor.name = "Guest"`。重新运行，移出再放回。Remote 里这个节点应叫 Guest，画面上的 ID 应保持不变。

[课程目录](../../../index.md) · [下一节 · 入树回调](../04_callbacks/README.md)
