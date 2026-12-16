extends PanelContainer

const ACTOR_SCENE := preload("res://game/foundations/03_scene_and_node/actor.tscn")


func _ready() -> void:
	$Rows/Action.pressed.connect(_spawn)


func _spawn() -> void:
	var actor := ACTOR_SCENE.instantiate()
	actor.name = "Actor" + str($Actors.get_child_count() + 1)
	$Actors.add_child(actor)
	$Rows/Result.text = str("实例数    ", $Actors.get_child_count(), "        最新实例    ", actor.name)
