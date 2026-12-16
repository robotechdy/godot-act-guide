extends PanelContainer

var early: String
@onready var snapshot = $Rows/Result.text


func _enter_tree():
	early = $Rows/Result.text
	print("Chapter._enter_tree()    ", early)


func _ready():
	print("Chapter._ready()    ", snapshot)
	$Rows/Hint.text = str("_enter_tree()    ", early, "        @onready    ", snapshot)
