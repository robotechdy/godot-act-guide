extends Node

@export var foundations: Array[ProjectEntry] = []
@export var entries: Array[ProjectEntry] = []

var current_entry: ProjectEntry

@onready var content: Node = $Content
@onready var menu: Control = $Navigation/Menu
@onready var sections: TabBar = $Navigation/Menu/Scroll/Items/Sections
@onready var items: VBoxContainer = $Navigation/Menu/Scroll/Items/Lessons
@onready var toolbar: Control = $Navigation/Toolbar
@onready var heading: Label = $Navigation/Toolbar/Buttons/Heading


func _ready() -> void:
	$Navigation/Toolbar/Buttons/Reset.pressed.connect(_reset_chapter)
	$Navigation/Toolbar/Buttons/Home.pressed.connect(_show_menu)
	sections.add_tab("Part 0 · 基础知识")
	sections.add_tab("01–08 · 节点与脚本")
	sections.tab_changed.connect(_build_menu)
	_build_menu(sections.current_tab)
	_show_menu()


func _build_menu(section: int) -> void:
	for row in items.get_children():
		items.remove_child(row)
		row.queue_free()

	var lessons := foundations if section == 0 else entries
	if lessons.is_empty():
		var notice := Label.new()
		notice.text = "请在 Main 中为本组添加课程。"
		items.add_child(notice)
		return

	for index in lessons.size():
		var entry := lessons[index]
		if entry == null or entry.scene == null or entry.title.is_empty():
			push_error("%s 第 %d 项缺少标题或场景。" % [sections.get_tab_title(section), index + 1])
			continue
		_add_menu_row(entry)


func _add_menu_row(entry: ProjectEntry) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 24)
	items.add_child(row)

	var button := Button.new()
	button.custom_minimum_size = Vector2(274, 48)
	button.text = entry.title
	button.pressed.connect(_open_chapter.bind(entry))
	row.add_child(button)

	var description := Label.new()
	description.text = entry.summary
	description.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.add_child(description)


func _open_chapter(entry: ProjectEntry) -> void:
	_clear_chapter()
	current_entry = entry
	menu.hide()
	toolbar.show()
	heading.text = entry.title
	content.add_child(entry.scene.instantiate())


func _reset_chapter() -> void:
	if current_entry != null:
		_open_chapter(current_entry)


func _show_menu() -> void:
	_clear_chapter()
	current_entry = null
	toolbar.hide()
	menu.show()


func _clear_chapter() -> void:
	for chapter in content.get_children():
		# 先移出旧章节，新章节就能立即使用同一个节点名。
		content.remove_child(chapter)
		chapter.queue_free()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
