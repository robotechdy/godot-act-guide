extends PanelContainer

# 移出后，$Actor 路径会失效。先保存节点引用，稍后才能把它放回去。
@onready var actor: Node = $Actor


func _ready() -> void:
	$Rows/Toggle.pressed.connect(_on_toggle_pressed)
	_show_actor_status()


func _on_toggle_pressed() -> void:
	if actor.is_inside_tree():
		remove_child(actor)
	else:
		add_child(actor)
	_show_actor_status()


func _show_actor_status() -> void:
	var id_text := str("     ID  ", actor.get_instance_id())
	if actor.is_inside_tree():
		$Rows/Toggle.text = "移出"
		$Rows/Result.text = "树内" + id_text
	else:
		$Rows/Toggle.text = "放回"
		$Rows/Result.text = "树外" + id_text


func _exit_tree() -> void:
	# 退出本节时，只有已经移出的节点需要单独释放。
	if actor.get_parent() == null:
		actor.free()
