extends Button

# 每个按钮各有一份计数。
var value := 0


func _ready() -> void:
	pressed.connect(_on_pressed)
	_show_count()


func _on_pressed() -> void:
	value += 1
	_show_count()


func _show_count() -> void:
	text = str(name, "    ·    ", value)
