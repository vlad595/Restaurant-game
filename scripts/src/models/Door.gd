class_name Door
extends StaticBody3D
@export var triggerArea: Area3D

var isOpen = false
var rotation_angle: int

func _ready() -> void:
	if triggerArea == null:
		print("Attach trigger area to door " + get_parent().name)
		return
	
	rotation_angle = get_parent().rotation_degrees.y

	triggerArea.body_entered.connect(open_door)
	triggerArea.body_exited.connect(close_door)

func open_door(body: Node3D):
	print("Body entered: " + body.name)
	isOpen = true
	var local_pos = to_local(body.global_position)
	var tween = create_tween()
	if local_pos.x < -1:
		tween.tween_property(get_parent(), "rotation_degrees:y", get_parent().rotation_degrees.y + -90, 0.2).set_trans(Tween.TRANS_SINE)
	else: tween.tween_property(get_parent(), "rotation_degrees:y", get_parent().rotation_degrees.y + 90, 0.2).set_trans(Tween.TRANS_SINE)

func close_door(body: Node3D):
	isOpen = false
	print("Body exited: " + body.name)
	var tween = create_tween()
	tween.tween_property(get_parent(), "rotation_degrees:y", rotation_angle, 0.2).set_trans(Tween.TRANS_SINE)
