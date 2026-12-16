extends PanelContainer

@onready var actor: Node = $Actor


func _ready() -> void:
	$Rows/Action.pressed.connect(_rename_actor)
	_show_paths()


func _rename_actor() -> void:
	actor.name = "Hero" if actor.name == "Actor" else "Actor"
	_show_paths()


func _show_paths() -> void:
	var found := get_node_or_null("Actor")
	var lookup := str(found.name) if found != null else "null"
	$Rows/Result.text = str("查找 Actor    ", lookup, "\n保存的引用    ", actor.get_path())
