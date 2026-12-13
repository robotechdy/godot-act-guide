extends PanelContainer

const ACTOR_SCENE := preload("res://game/tutorials/02_instances/actor.tscn")


func _ready() -> void:
	for actor_name in ["A", "B"]:
		var actor := ACTOR_SCENE.instantiate()
		actor.name = actor_name
		add_child(actor)

		$Rows/Result.text += str(actor.name, "     ID  ", actor.get_instance_id(), "\n")
