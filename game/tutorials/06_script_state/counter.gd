extends Button

var value := 0


func _ready() -> void:
	_refresh()


func _pressed() -> void:
	value += 1
	_refresh()


func _refresh() -> void:
	text = "%s    ·    %d" % [name, value]
