extends Control

@onready var health_bar: ProgressBar = $healthBar
@onready var stamina_bar: ProgressBar = $staminaBar


func updateHealth(newHealth: int):
	health_bar.value = newHealth
func updateStamina(newStamina: int):
	stamina_bar.value = newStamina
