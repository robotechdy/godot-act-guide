extends PanelContainer


func _ready():
	var a = $Rows/Counters/A
	var b = $Rows/Counters/B
	a.pressed.connect(_select.bind(a))
	b.pressed.connect(_select.bind(b))


func _select(source: Button) -> void:
	$Rows/Hint.text = str("回调收到的按钮    ", source.name)
