extends CharacterBody3D

@onready var anim_player = $LowPolyCharacterTutorialMirrored/AnimationPlayer
@onready var nav_agent = $NavigationAgent3D
var speed = 1.5

func _ready() -> void:
	nav_agent.velocity_computed.connect(Callable(_on_velocity_computed))

func set_target(target: Vector3):
	target.x = randf_range(1, 2.5)
	nav_agent.target_position = target

func _physics_process(delta: float) -> void:
	if nav_agent.is_navigation_finished():
		return
	
	var next_path_pos = nav_agent.get_next_path_position()
	var current_position = global_transform.origin
	var direction = (next_path_pos - current_position).normalized()
	#var direction = Vector3(-0.7, 0, 0.3)
	var new_velocity = direction * speed
	new_velocity.y = 0
	
	compute_rotation(direction, delta)
	_on_velocity_computed(new_velocity)

func _on_velocity_computed(set_velocity):
	velocity = set_velocity
	anim_player.play("Walk")
	move_and_slide()

func compute_rotation(direction: Vector3, delta: float):
	var directionVector2: Vector2 = Vector2(direction.x, direction.z)
	var degrees_rotation = atan2(directionVector2.y, -directionVector2.x)
	rotation.y = degrees_rotation


func _on_navigation_agent_3d_navigation_finished() -> void:
	queue_free()
	print("target reached")
