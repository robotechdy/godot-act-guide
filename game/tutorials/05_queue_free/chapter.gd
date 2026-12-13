extends PanelContainer


func _release() -> void:
	$Rows/Release.disabled = true
	var actor := $Actor
	actor.queue_free()
	$Rows/Result.text = "调用后立即检查    %s" % is_instance_valid(actor)
	await get_tree().create_timer(0.5).timeout
	$Rows/Result.text += "\n半秒后再检查    %s" % is_instance_valid(actor)
