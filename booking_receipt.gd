extends Control

@onready var receipt_label: Label = $VBoxContainer/ReceiptLabel
@onready var back_button: Button = $VBoxContainer/BackButton

func _ready() -> void:
	back_button.text = "Book Another Device"
	back_button.pressed.connect(_on_back_pressed)
	
	_generate_receipt()

func _generate_receipt() -> void:
	# Pull stored choices from SceneTree metadata
	var room = get_tree().get_meta("room", "N/A")
	var period = get_tree().get_meta("period", "N/A")
	var laptop = get_tree().get_meta("selected_laptop", "N/A")
	
	receipt_label.text = "===============================\n"
	receipt_label.text += "    LAPTOP RESERVATION PASS    \n"
	receipt_label.text += "===============================\n\n"
	receipt_label.text += "Device: Laptop #" + str(laptop) + "\n"
	receipt_label.text += "Location: " + str(room) + "\n"
	receipt_label.text += "Time Window: " + str(period) + "\n"
	receipt_label.text += "Status: RESERVED & READY\n\n"
	receipt_label.text += "Show this digital pass to IT or Library Staff at pickup."

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/DeviceSearchScene.tscn")
