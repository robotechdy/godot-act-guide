extends Node

signal changed(value: int)

var value := 0


func increment() -> void:
	value += 1
	changed.emit(value)
