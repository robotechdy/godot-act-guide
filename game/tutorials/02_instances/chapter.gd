extends PanelContainer

const ACTOR = preload("res://game/tutorials/02_instances/actor.tscn")


func _ready() -> void:
	for actor_name in ["A", "B"]:
		var actor := ACTOR.instantiate()
		actor.name = actor_name
		add_child(actor)
		$Rows/Result.text += "%s     ID  %d\n" % [actor.name, actor.get_instance_id()]
