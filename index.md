# 课程目录

每节都能独立运行。第一次建议按顺序学。先试画面里的操作，再看脚本，最后改一处代码验证猜想。

[打开工程](README.md) · [在编辑器里找运行节点](docs/editor.md)

## 先看节点

| 小节 | 运行时观察什么 |
| --- | --- |
| [01 节点路径](game/tutorials/01_scene_tree/README.md) | 直接运行本节和从目录进入时，Actor 的路径差在哪儿？ |
| [02 场景实例](game/tutorials/02_instances/README.md) | 同一个场景创建的两个节点，ID 一样吗？ |
| [03 移出与放回](game/tutorials/03_detach/README.md) | 把节点移出树再放回，ID 会变吗？ |
| [04 入树回调](game/tutorials/04_callbacks/README.md) | 同一个节点再次入树，哪些函数会再执行？ |
| [05 释放节点](game/tutorials/05_queue_free/README.md) | 调用 `queue_free()` 后，引用立刻失效吗？ |

## 再看脚本如何协作

| 小节 | 运行时观察什么 |
| --- | --- |
| [06 实例变量](game/tutorials/06_script_state/README.md) | 两个按钮挂同一个脚本，计数会一起变吗？ |
| [07 子节点分工](game/tutorials/07_composition/README.md) | 把计数交给子节点后，界面从哪里读数？ |
| [08 信号通知](game/tutorials/08_signals/README.md) | 计数变化后，子节点怎样通知界面？ |

## 学完以后

试着解释第 3 节和第 5 节的区别。再对照第 7、8 节，画出数字从 State 到界面的路径。

[Unity 概念对照](docs/unity.md)供随时查阅。[后续计划](docs/roadmap.md)列出走向 3D 动作游戏的练习方向，这些内容尚未实现。
