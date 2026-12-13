class_name ProjectEntry
extends Resource
## 课程目录中的一行。在 Main 的 entries 中填写标题、简介和场景。

@export var title: String = ""
@export_multiline var summary: String = ""
@export var scene: PackedScene
