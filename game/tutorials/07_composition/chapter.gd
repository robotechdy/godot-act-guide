extends PanelContainer


func _ready() -> void:
	$Rows/Add.pressed.connect(_on_add_pressed)


func _on_add_pressed() -> void:
	$State.increment()
	$Rows/Result.text = str($State.value)
