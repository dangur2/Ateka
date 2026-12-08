extends Control

@onready var control: Control = $"."

func _ready():
	control.visible = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("openInventory"):
		control.visible =! visible
func update(inventory: Array):
	print(inventory)
