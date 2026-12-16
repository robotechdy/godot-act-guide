extends PanelContainer


func _ready() -> void:
	$Rows/Action.pressed.connect(_create_probe)


func _create_probe() -> void:
	var probe := Node.new()
	probe.name = "Probe"
	add_child(probe)
	$Rows/Result.text = str(probe.get_path())
	$Rows/Action.disabled = true
