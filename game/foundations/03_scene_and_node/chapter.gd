extends PanelContainer

const ACTOR_SCENE = preload("res://game/foundations/03_scene_and_node/actor.tscn")


func _ready():
	var actor = ACTOR_SCENE.instantiate()
	var before = actor.is_inside_tree()
	$Actors.add_child(actor)
	var after = actor.is_inside_tree()
	$Rows/Result.text = str("instantiate()    ", before, "\nadd_child()    ", after)
