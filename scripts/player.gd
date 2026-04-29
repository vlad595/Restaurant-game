extends CharacterBody3D
@export var SPEED = 5.0
@export var Rotation_Speed = 10.0
@onready var player = $Player
@onready var Anim = $Player/AnimationPlayer
var startDraggingPos
var rawDirection: Vector2
var isAbleToMove: bool = true

func _physics_process(delta: float) -> void:
	#var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var lapDir = (transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()
	if (!isAbleToMove): return
	
	var direction = (transform.basis * Vector3(rawDirection.x, 0, rawDirection.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		Anim.play("Walk")
		
		player.rotation.y = lerp_angle(player.rotation.y, atan2(direction.x, direction.z), Rotation_Speed * delta)

	else:
		Anim.play("Idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		startDraggingPos = event.position
	if event is InputEventScreenDrag:
		rawDirection = startDraggingPos.direction_to(event.position)
	if event is InputEventScreenTouch and event.is_released():
		rawDirection = Vector2(0, 0)


func _on_canvas_layer_menu_openned() -> void:
	isAbleToMove = !isAbleToMove
