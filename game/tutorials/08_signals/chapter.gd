extends PanelContainer


func _ready() -> void:
	$Rows/Add.pressed.connect($State.increment)
	$State.changed.connect(_show_value)


func _show_value(value: int) -> void:
	$Rows/Result.text = str(value)
