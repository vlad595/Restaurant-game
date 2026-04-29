class_name Chair extends StaticBody3D


@onready var triggerArea: Area3D = $Area3D
static var max_id = 0

var id: String
var isOccupied = false:
	set(value):
		if isOccupied != value:
			isOccupied = value
			state_changed.emit(self, value)

signal state_changed(chair_node: Chair, value: bool)
	
func _ready() -> void:
	max_id += 1
	id = str(max_id)
	
	if triggerArea == null:
		print("The chair '{id}' does not have trigger area")
		return
	
	triggerArea.body_entered.connect(_on_area_body_entered)
	triggerArea.body_exited.connect(_on_area_body_exited)

func _on_area_body_entered(body: Node):
	if not body is CharacterBody3D:
		return
	
	isOccupied = true
	print("The chair " + id + " is occupied")

func _on_area_body_exited(body: Node):
	if not body is CharacterBody3D:
		return
	
	isOccupied = false
	print("The chair " + id + " is not occupied")
