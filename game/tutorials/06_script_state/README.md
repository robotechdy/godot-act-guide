# 06 实例变量

## 目标

确认两个节点共用同一个脚本时，实例变量由谁保存。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)。点两次 **A**，再点一次 **B**。

## 预期现象

点 A 后，A 显示 2，B 仍是 0。点 B 后，A 保持 2，B 变成 1。

## 原理与代码

两个按钮都挂了 [counter.gd](counter.gd)。每个按钮各有一份 `value`。点击时，只有被点的按钮执行 `_pressed()`，给自己的 `value` 加一。

## 小练习

把 `var value := 0` 改成 `var value := 5`。重新运行，只点一次 B。A 应显示 5，B 应显示 6。

[课程目录](../../../index.md) · [下一节 · 子节点分工](../07_composition/README.md)
