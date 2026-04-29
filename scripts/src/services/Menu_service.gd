extends CanvasLayer
@onready var menu = $ManagementMenu
@onready var menuButton = $Button
signal menu_openned

func _ready() -> void:
	menu.visible = false

func _on_button_pressed() -> void:
	menu.visible = true
	menuButton.visible = false
	menu_openned.emit()


func _on_management_menu_close_menu() -> void:
	print("close signal emmited")
	menu_openned.emit()
	menu.visible = false
	menuButton.visible = true
