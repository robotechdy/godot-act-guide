extends PanelContainer


func _ready():
	for button in [$Rows/Counters/A, $Rows/Counters/B]:
		var native_type = button.get_class()
		var matches = button is PracticeCounter
		button.text = str(button.name, "    ", native_type, "\nis PracticeCounter    ", matches)
