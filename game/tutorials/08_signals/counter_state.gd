extends Node

signal value_changed(new_value: int)

var value := 0


func increment() -> void:
	value += 1
	value_changed.emit(value)
