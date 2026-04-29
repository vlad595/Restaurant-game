extends Node3D

@export var customer_scene: PackedScene
var npc_spawn_timer: Timer

func spawn_customer():
	var new_customer = customer_scene.instantiate()
	new_customer.global_position = $NpcStart.global_position
	add_child(new_customer)
	new_customer.set_target($NpcEnd.global_position)

func _ready() -> void:
	spawn_customer()
	npc_spawn_timer = Timer.new()
	add_child(npc_spawn_timer)
	npc_spawn_timer.timeout.connect(spawn_customer)
	npc_spawn_timer.start(10)
