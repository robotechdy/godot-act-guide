extends PanelContainer

@onready var actor: Node = $Actor


func _ready() -> void:
	_refresh()


func _toggle() -> void:
	if actor.is_inside_tree():
		remove_child(actor)
	else:
		add_child(actor)
	_refresh()


func _refresh() -> void:
	var inside := actor.is_inside_tree()
	$Rows/Toggle.text = "移出" if inside else "放回"
	var location := "树内" if inside else "树外"
	$Rows/Result.text = "%s     ID  %d" % [location, actor.get_instance_id()]


func _exit_tree() -> void:
	# 移出的节点不会随本节一起释放。
	if actor.get_parent() == null:
		actor.free()
