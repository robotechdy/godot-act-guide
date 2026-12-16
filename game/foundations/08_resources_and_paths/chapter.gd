extends PanelContainer

const NORMAL := preload("res://game/foundations/08_resources_and_paths/normal.tres")

var highlighted := false


func _ready() -> void:
	$Rows/Action.pressed.connect(_switch_style)
	print("用户目录：", ProjectSettings.globalize_path("user://"))
	_apply_style(NORMAL)


func _switch_style() -> void:
	highlighted = not highlighted
	if highlighted:
		var path := "res://game/foundations/08_resources_and_paths/highlight.tres"
		_apply_style(load(path) as LabelSettings)
	else:
		_apply_style(NORMAL)


func _apply_style(settings: LabelSettings) -> void:
	$Rows/Result.label_settings = settings
	$Rows/Result.text = settings.resource_path.get_file()
	$Rows/Path.text = settings.resource_path
