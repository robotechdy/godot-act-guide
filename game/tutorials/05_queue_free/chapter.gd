extends PanelContainer


func _ready() -> void:
	$Rows/Release.pressed.connect(_on_release_pressed)


func _on_release_pressed() -> void:
	$Rows/Release.disabled = true
	var actor := $Actor

	# Godot 在帧末才释放节点，此时引用仍然有效。
	actor.queue_free()
	$Rows/Result.text = str("已排队    ", actor.is_queued_for_deletion())
	$Rows/Result.text += str("        当前有效    ", is_instance_valid(actor))

	# 等半秒是为了让读者看清两次检查的结果。
	await get_tree().create_timer(0.5).timeout
	$Rows/Result.text += str("\n半秒后再检查    ", is_instance_valid(actor))
