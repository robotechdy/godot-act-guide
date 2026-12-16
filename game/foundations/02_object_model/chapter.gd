extends PanelContainer


func _ready():
	var from_chapter = has_node("Result")
	var from_rows = $Rows.has_node("Result")
	$Rows/Result.text = str("Chapter → Result    ", from_chapter, "\nRows → Result    ", from_rows)
