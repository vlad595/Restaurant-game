extends Node3D

var bar_chairs: Array[Chair]

func _ready() -> void:
	bar_chairs.assign(get_tree().get_nodes_in_group("Bar_chairs"))
	print("Finded chairs: ", bar_chairs.size())
