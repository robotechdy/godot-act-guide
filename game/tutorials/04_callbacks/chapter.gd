extends PanelContainer


func _ready() -> void:
	_show_counts()


func _reenter() -> void:
	var actor := $Actor
	remove_child(actor)
	add_child(actor)
	_show_counts()


func _show_counts() -> void:
	$Rows/Result.text = "_enter_tree()   %d      _ready()   %d" % [
		$Actor.enter_count, $Actor.ready_count
	]
