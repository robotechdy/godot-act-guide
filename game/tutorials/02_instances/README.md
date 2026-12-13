# 02 场景实例

## 目标

用同一份场景创建两个节点，凭实例 ID 区分它们。

## 操作

按 F6 运行 [chapter.tscn](chapter.tscn)，比较 A 和 B 旁边的数字。在编辑器的 **Scene → Remote** 中展开 Chapter 下的 A 和 B。

## 预期现象

A 和 B 各有一个 Marker，两个实例的 ID 不同。每次运行时，具体数字可能变化。

## 原理与代码

[chapter.gd](chapter.gd) 用 `preload()` 加载 [actor.tscn](actor.tscn)，得到一份 `PackedScene` 场景资源。`_ready()` 每调用一次 `instantiate()` 就新建一棵子树，再用 `add_child()` 把它放到 Chapter 下。

```mermaid
flowchart TD
    P["actor.tscn"] -->|instantiate| A["A"]
    P -->|instantiate| B["B"]
    A --> M1["Marker"]
    B --> M2["Marker"]
```

## 小练习

停止运行，在 [actor.tscn](actor.tscn) 的 Actor 下添加名为 Sensor 的 Node。保存后选回本节的 chapter.tscn，按 F6。Remote 里 A 和 B 应各有一个 Sensor。

[课程目录](../../../index.md) · [下一节 · 移出与放回](../03_detach/README.md)
