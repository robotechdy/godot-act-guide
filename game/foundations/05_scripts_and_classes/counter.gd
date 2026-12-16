class_name PracticeCounter
extends Button

var count := 0


func _ready() -> void:
	pressed.connect(_increment)
	_refresh()


func _increment() -> void:
	count += 1
	_refresh()


func reset_count() -> void:
	count = 0
	_refresh()


func _refresh() -> void:
	text = str(name, "    ·    ", count)
