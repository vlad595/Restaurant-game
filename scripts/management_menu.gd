extends Control

@onready var button1 = $VBoxContainer/HBoxContainer/Button
@onready var button2 = $VBoxContainer/HBoxContainer/Button2
@onready var button3 = $VBoxContainer/HBoxContainer/Button3

@onready var tab1 = $VBoxContainer/Control/PanelContainer/VBoxContainer
@onready var tab2 = $VBoxContainer/Control/PanelContainer/VBoxContainer2
@onready var tab3 = $VBoxContainer/Control/PanelContainer/VBoxContainer3

@export var anim_Speed: float = 1

signal close_menu

func _on_button_2_pressed() -> void:
	tab1.visible = false
	tab3.visible = false
	tab2.visible = true
	var tween = create_tween()
	tween.tween_property(button1, "custom_minimum_size:y", 125, anim_Speed)
	tween.parallel().tween_property(button2, "custom_minimum_size:y", 160, anim_Speed)
	tween.parallel().tween_property(button3, "custom_minimum_size:y", 125, anim_Speed)


func _on_button1_pressed() -> void:
	tab2.visible = false
	tab3.visible = false
	tab1.visible = true
	var tween = create_tween()
	tween.tween_property(button1, "custom_minimum_size:y", 160, anim_Speed)
	tween.parallel().tween_property(button2, "custom_minimum_size:y", 125, anim_Speed)
	tween.parallel().tween_property(button3, "custom_minimum_size:y", 125, anim_Speed)

func _on_button_3_pressed() -> void:
	tab2.visible = false
	tab3.visible = true
	tab1.visible = false
	var tween = create_tween()
	tween.tween_property(button1, "custom_minimum_size:y", 125, anim_Speed)
	tween.parallel().tween_property(button2, "custom_minimum_size:y", 125, anim_Speed)
	tween.parallel().tween_property(button3, "custom_minimum_size:y", 160, anim_Speed)


func _on_close_button_pressed() -> void:
	close_menu.emit()
	print("Close button pressed")
