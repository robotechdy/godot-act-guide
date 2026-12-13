extends PanelContainer


func _increment() -> void:
	$State.increment()
	$Rows/Result.text = str($State.value)
