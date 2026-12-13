extends PanelContainer


func _ready() -> void:
	$Rows/Add.pressed.connect($State.increment)
	$State.value_changed.connect(_show_value)


func _show_value(new_value: int) -> void:
	$Rows/Result.text = str(new_value)
