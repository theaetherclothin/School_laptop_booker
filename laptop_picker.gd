extends Control
@onready var laptop_grid: GridContainer = $VBoxContainer/ScrollContainer/LaptopGrid if $VBoxContainer.has_node("ScrollContainer") else $VBoxContainer/LaptopGrid
@onready var status_label: Label = $VBoxContainer/StatusLabel
@onready var reserve_button: Button = $VBoxContainer/ReserveButton

var total_laptops: int = 15
var selected_laptop: int = -1

func _ready() -> void:
	# Ensure reserve button is explicitly visible and sized
	reserve_button.visible = true
	reserve_button.custom_minimum_size = Vector2(300, 50)
	reserve_button.text = "Confirm Laptop Reservation"
	reserve_button.disabled = true
	
	reserve_button.pressed.connect(_on_reserve_pressed)
	_build_laptop_grid()

func _build_laptop_grid() -> void:
	for child in laptop_grid.get_children():
		child.queue_free()

	for i in range(1, total_laptops + 1):
		var btn := Button.new()
		btn.custom_minimum_size = Vector2(70, 70)
		
		if i in GlobalData.unavailable_laptops:
			btn.disabled = true
			btn.text = "Laptop " + str(i) + "\n[Taken]"
		else:
			btn.text = "Laptop " + str(i) + "\n[Ready]"
			btn.pressed.connect(_select_laptop.bind(i, btn))
			
		laptop_grid.add_child(btn)

func _select_laptop(laptop_num: int, button: Button) -> void:
	for child in laptop_grid.get_children():
		if not child.disabled:
			child.modulate = Color.WHITE
			
	selected_laptop = laptop_num
	button.modulate = Color.GREEN
	
	status_label.text = "Selected Device: Laptop #" + str(selected_laptop)
	reserve_button.disabled = false # Enable confirm button on click

func _on_reserve_pressed() -> void:
	if selected_laptop != -1:
		GlobalData.book_laptop(selected_laptop)
		get_tree().set_meta("selected_laptop", selected_laptop)
		get_tree().change_scene_to_file("res://Scenes/BookingReceiptScene.tscn")
