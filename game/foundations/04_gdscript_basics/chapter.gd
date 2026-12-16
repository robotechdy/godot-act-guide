extends PanelContainer

var threshold := 5


func _ready() -> void:
	$Rows/Action.pressed.connect(_switch_threshold)
	_show_total()


func _switch_threshold() -> void:
	if threshold == 5:
		threshold = 8
	else:
		threshold = 5
	_show_total()


func total_at_least(scores: Array[int], minimum: int) -> int:
	var total := 0
	for score in scores:
		if score >= minimum:
			total += score
	return total


func _show_total() -> void:
	var scores: Array[int] = [3, 5, 8]
	var total := total_at_least(scores, threshold)
	$Rows/Result.text = str("分数   ", scores, "        门槛   ", threshold, "        总分   ", total)
