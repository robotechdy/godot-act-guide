# 课程目录

第一次用 Godot，建议先做 00.1 和 00.4，再做[实验 01](game/tutorials/01_scene_tree/README.md)。熟悉编辑器的话，可以直接做实验，遇到问题再回来查。

[打开工程](README.md) · [在编辑器里找运行节点](docs/editor.md)

## Part 0 · Godot 基础知识

每一节都有自己的场景、脚本和图文说明。点 **Run Project → Part 0 · 基础知识** 选课，或打开本节的 `chapter.tscn`，点 **Run Current Scene** 单独运行。

| 章节 | 解决什么问题 |
| --- | --- |
| [00.1 认识编辑器](game/foundations/01_editor_overview/README.md) | 同一个标签，为什么 Local 显示「等待启动」，Remote 显示「正在运行」？ |
| [00.2 Godot 的对象模型](game/foundations/02_object_model/README.md) | Node、RefCounted 和 Resource 分别由谁管理寿命？ |
| [00.3 场景与节点](game/foundations/03_scene_and_node/README.md) | 场景和 Unity Prefab 有什么联系？什么时候才会创建节点？ |
| [00.4 给 C# 开发者的 GDScript 入门](game/foundations/04_gdscript_basics/README.md) | 怎么读 `:=`、`->`、缩进、条件和循环？ |
| [00.5 脚本、类与实例](game/foundations/05_scripts_and_classes/README.md) | 两个按钮挂同一个脚本，为什么计数能各自保存？ |
| [00.6 查找节点与保存引用](game/foundations/06_node_access/README.md) | `$Actor` 从哪里开始找？节点改名后怎样找回来？ |
| [00.7 导出属性与 Inspector](game/foundations/07_editor_integration/README.md) | `@export` 的值存在哪儿？为什么默认耐力是 3，运行时却从 5 开始？ |
| [00.8 资源与文件路径](game/foundations/08_resources_and_paths/README.md) | `res://` 和 `user://` 指向哪里？什么时候用 `load` 或 `preload`？ |
| [00.9 调试：从断点追到调用者](game/foundations/09_debugging_basics/README.md) | 怎么用断点和调用栈查出是谁发了信号？ |

## 实验 01–05 · 先看节点

在游戏目录切到 **01–08 · 节点与脚本**，可以找到以下 8 节实验。先试画面里的操作，再看脚本，最后改一处代码验证猜想。

| 小节 | 运行时观察什么 |
| --- | --- |
| [01 节点路径](game/tutorials/01_scene_tree/README.md) | 直接运行本节和从目录进入时，Actor 的路径差在哪儿？ |
| [02 场景实例](game/tutorials/02_instances/README.md) | 同一个场景创建的两个节点，ID 一样吗？ |
| [03 移出与放回](game/tutorials/03_detach/README.md) | 把节点移出树再放回，ID 会变吗？ |
| [04 入树回调](game/tutorials/04_callbacks/README.md) | 同一个节点再次入树，哪些函数会再执行？ |
| [05 释放节点](game/tutorials/05_queue_free/README.md) | 调用 `queue_free()` 后，引用立刻失效吗？ |

## 实验 06–08 · 再看脚本如何协作

| 小节 | 运行时观察什么 |
| --- | --- |
| [06 实例变量](game/tutorials/06_script_state/README.md) | 两个按钮挂同一个脚本，计数会一起变吗？ |
| [07 子节点分工](game/tutorials/07_composition/README.md) | 把计数交给子节点后，界面从哪里读数？ |
| [08 信号通知](game/tutorials/08_signals/README.md) | 计数变化后，子节点怎样通知界面？ |

## 学完以后

试着解释第 3 节和第 5 节的区别。再对照第 7、8 节，画出数字从 State 到界面的路径。

[Unity 概念对照](docs/unity.md)供随时查阅。[后续计划](docs/roadmap.md)列出走向 3D 动作游戏的练习方向，这些内容尚未实现。
