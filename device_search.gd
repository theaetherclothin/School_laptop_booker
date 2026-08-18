extends Control

@onready var roominput: OptionButton = $VBoxContainer/RoomOption
@onready var periodinput: OptionButton = $VBoxContainer/PeriodOption

func _ready() -> void:
	ThemeManager.apply_app_theme(self)
	ThemeManager.style_button($VBoxContainer/SearchButton, Color("#2563eb"))
	$VBoxContainer/SearchButton.pressed.connect(onsearchpresed)
	roominput.clear()
	periodinput.clear()
	roominput.add_item("Library (Cart A - Chromebooks)")
	roominput.add_item("Room 102 (Cart B - MacBooks)")
	periodinput.add_item("Period 1 (8:30 AM - 9:30 AM)")
	periodinput.add_item("Period 2 (9:45 AM - 10:45 AM)")
	periodinput.add_item("Period 3 (11:00 AM - 12:00 PM)")

func onsearchpresed() -> void:
	get_tree().set_meta("room", roominput.get_item_text(roominput.selected))
	get_tree().set_meta("period", periodinput.get_item_text(periodinput.selected))
	get_tree().change_scene_to_file("res://Scenes/LaptopPickerScene.tscn")
