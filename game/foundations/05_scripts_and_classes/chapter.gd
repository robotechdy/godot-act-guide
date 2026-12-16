extends PanelContainer

@onready var first: PracticeCounter = $Rows/Counters/A


func _ready() -> void:
	$Rows/Action.pressed.connect(first.reset_count)
