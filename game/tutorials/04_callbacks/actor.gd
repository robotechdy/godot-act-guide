extends Node3D

var enter_count := 0
var ready_count := 0


func _enter_tree() -> void:
	enter_count += 1


func _ready() -> void:
	ready_count += 1
