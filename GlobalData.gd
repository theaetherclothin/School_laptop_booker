extends Node

# Central array tracking occupied laptops across all scenes
var unavailable_laptops: Array[int] = [3, 7, 12] # Initial taken laptops

# Function to register a new booking
func book_laptop(laptop_num: int) -> void:
	if not laptop_num in unavailable_laptops:
		unavailable_laptops.append(laptop_num)
