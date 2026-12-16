extends PanelContainer

@export_range(1, 20) var initial_stamina: int = 3

var stamina: int


func _ready() -> void:
	stamina = initial_stamina
	$Rows/Action.pressed.connect(_train)
	_show_stamina()


func _train() -> void:
	stamina -= 1
	_show_stamina()


func _show_stamina() -> void:
	$Rows/Result.text = str("初始耐力    ", initial_stamina, "        当前耐力    ", stamina)
	$Rows/Action.disabled = stamina == 0
