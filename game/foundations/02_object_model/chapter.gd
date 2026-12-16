extends PanelContainer

var token := Resource.new()
var token_ref: WeakRef = weakref(token)

@onready var actor: Node = $Actor
@onready var actor_ref: WeakRef = weakref(actor)


func _ready() -> void:
	$Rows/Action.pressed.connect(_release)
	_show_status()


func _release() -> void:
	actor = null
	token = null
	$Rows/Action.disabled = true
	_show_status()


func _show_status() -> void:
	var node_alive := actor_ref.get_ref() != null
	var resource_alive := token_ref.get_ref() != null
	$Rows/Result.text = str("Node    ", node_alive, "          Resource    ", resource_alive)
