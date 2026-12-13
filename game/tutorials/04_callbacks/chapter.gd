extends PanelContainer


func _ready() -> void:
	$Rows/Again.pressed.connect(_on_again_pressed)
	_show_counts()


func _on_again_pressed() -> void:
	var actor := $Actor
	remove_child(actor)
	add_child(actor)
	_show_counts()


func _show_counts() -> void:
	var enter_text := str("_enter_tree()   ", $Actor.enter_count)
	var ready_text := str("_ready()   ", $Actor.ready_count)
	$Rows/Result.text = enter_text + "      " + ready_text
