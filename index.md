# 课程目录

面向熟悉 Python 和 Unity 3D、第一次使用 Godot 的开发者。初次使用建议按顺序做 00.1–00.4。遇到具体问题，也可以直接打开某一节。每节都有自己的场景、关键代码、截图与自检步骤。

[打开工程](README.md) · [编辑器操作](docs/editor.md) · [从 Unity 迁移](docs/unity.md) · [后续计划](docs/roadmap.md)

## Part 0 · Godot 基础知识

点 **Run Project → Part 0 · 基础知识** 选课。要单独运行，打开本节的 `chapter.tscn`，点 **Run Current Scene**。

| 章节 | 在 Godot 中验证什么 |
| --- | --- |
| [00.1 认识编辑器](game/foundations/01_editor_overview/README.md) | 游戏里改过的 Text，为什么在 Local 里看不到？ |
| [00.2 相对节点路径](game/foundations/02_object_model/README.md) | `$Rows/Result` 从谁开始查？同一条路径换个起点会怎样？ |
| [00.3 实例化与入树](game/foundations/03_scene_and_node/README.md) | `instantiate()` 之后有了 Actor，为什么 `is_inside_tree()` 仍为 false？ |
| [00.4 就绪顺序](game/foundations/04_gdscript_basics/README.md) | `_enter_tree()`、子节点的 `_ready()` 和父节点的 `@onready` 谁先执行？ |
| [00.5 脚本类型](game/foundations/05_scripts_and_classes/README.md) | `get_class()` 都返回 Button，为什么只有一个满足 `is PracticeCounter`？ |
| [00.6 查找节点](game/foundations/06_node_access/README.md) | 节点改名后，旧路径和 `@onready` 保存的引用各会怎样？ |
| [00.7 导出属性](game/foundations/07_editor_integration/README.md) | `@export_range` 默认值为 3，为什么场景启动时耐力是 5？ |
| [00.8 资源与路径](game/foundations/08_resources_and_paths/README.md) | 怎样用 `resource_path` 反查正在使用的 `.tres`？ |
| [00.9 断点调试](game/foundations/09_debugging_basics/README.md) | 怎样从信号接收者的断点追到 `emit`？延迟连接会改变什么？ |

**按需查阅**　[节点路径的三种写法](game/foundations/02_object_model/GDSCRIPT.md) · [节点、资源与弱引用](game/foundations/02_object_model/RESOURCES.md)

## 01–05 · 追踪一个节点的生命周期

在目录切到 **01–08 · 节点与脚本**。先比较路径和实例 ID，再区分改名、离树、再次入树和释放。

| 章节 | 在 Godot 中验证什么 |
| --- | --- |
| [01 节点路径](game/tutorials/01_scene_tree/README.md) | 同一场景从目录进入，为什么绝对路径多出 `Main/Content`？ |
| [02 场景实例](game/tutorials/02_instances/README.md) | 同一个场景资源产生的两个实例，怎样区分它们的运行时身份？ |
| [03 移出与放回](game/tutorials/03_detach/README.md) | `remove_child()` 后，Remote 里找不到的节点还活着吗？ |
| [04 入树回调](game/tutorials/04_callbacks/README.md) | 复用同一节点时，`_ready()` 默认会再执行吗？ |
| [05 释放节点](game/tutorials/05_queue_free/README.md) | 已加入删除队列的节点能否通过 `is_instance_valid` 检查？ |

## 06–08 · 让节点协作

| 章节 | 在 Godot 中验证什么 |
| --- | --- |
| [06 绑定回调参数](game/tutorials/06_script_state/README.md) | `pressed` 没有参数，怎样用 `bind()` 给回调传入按钮？ |
| [07 子节点分工](game/tutorials/07_composition/README.md) | 一个节点只能直接挂一份脚本，怎样把行为拆给子节点？ |
| [08 信号通知](game/tutorials/08_signals/README.md) | 谁声明、发出和接收带参数的自定义信号？ |

**自检**　一个对象从 Remote 消失，怎样判断它能否回到对象池？State 的值已变、界面没变，在哪一行打断点能分清直接调用和信号通知？
