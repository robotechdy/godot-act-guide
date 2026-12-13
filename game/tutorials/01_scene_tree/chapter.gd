extends PanelContainer


func _ready() -> void:
	var actor_path := $Actor.get_path()
	$Rows/Result.text = str(actor_path)
