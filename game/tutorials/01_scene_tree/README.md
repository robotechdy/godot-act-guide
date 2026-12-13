# 01 节点路径

## 目标

沿着节点路径，找出 Actor 在运行中的位置。

## 操作

1. 打开本节的 [chapter.tscn](chapter.tscn)，按 F6，记下画面上的路径。
2. 停止运行。按 F5，点 **01 节点路径**，再读一次路径。

## 预期现象

两条路径的末尾都是 `Chapter/Actor`。从目录进入时，中间多了 `Main/Content`。

```text
F6   /root/Chapter/Actor
F5   /root/Main/Content/Chapter/Actor
```

## 原理与代码

[chapter.gd](chapter.gd) 挂在 Chapter 上。场景就绪时，Godot 调用 `_ready()`。`$Actor.get_path()` 读取子节点 Actor 的完整路径。`str(actor_path)` 把路径转成文字，交给 `$Rows/Result` 标签显示。

F6 直接启动本节。F5 先启动 Main，再把本节放到 Content 下。

## 小练习

把 `$Actor.get_path()` 改成 `$Actor/Marker.get_path()`。保存后按 F6，路径末尾应多出 `/Marker`。

[课程目录](../../../index.md) · [下一节 · 场景实例](../02_instances/README.md)
