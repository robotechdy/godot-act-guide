extends Node

signal changed_score(points: int)

var total := 0


func add_points() -> void:
	total += 3
	print("Score 累加后：", total)
	changed_score.emit(total)
