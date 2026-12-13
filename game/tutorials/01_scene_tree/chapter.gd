extends PanelContainer


func _ready() -> void:
	$Rows/Result.text = str($Actor.get_path())
