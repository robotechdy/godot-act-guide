# 03 移出与放回

## 目标

判断把节点移出场景树后，能否再用同一个实例。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，记下 ID。点 **移出**，再点 **放回**。

## 预期现象

位置从「树内」变成「树外」，再回到「树内」。三次显示的 ID 相同。

## 原理与代码

在 [chapter.gd](chapter.gd) 里，`pressed.connect(_on_toggle_pressed)` 表示点击按钮时调用 `_on_toggle_pressed()`。

`remove_child(actor)` 把 Actor 移出树后，`$Actor` 就找不到它了。脚本在节点就绪时用 `@onready` 保存了 `actor` 引用。下次点击时，`add_child(actor)` 就能放回同一个节点。

## 小练习

在 `remove_child(actor)` 后加一行 `actor.name = "Guest"`。重新运行，移出再放回。Remote 里这个节点应叫 Guest，画面上的 ID 应保持不变。

[课程目录](../../../index.md) · [下一节 · 入树回调](../04_callbacks/README.md)
