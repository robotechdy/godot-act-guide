extends PanelContainer


func _ready() -> void:
	$Rows/Action.pressed.connect($Score.add_points)
	$Score.changed_score.connect(_show_score)


func _show_score(points: int) -> void:
	$Rows/Result.text = str(points)
	print("界面显示：", points)
