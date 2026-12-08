extends Node

signal healthChanged(newHealth: int)
signal staminaChanged(newStamina: int)

var maxHealth = 100
var currHealth = 100
var maxStamina = 100
var currStamina = 100

func takeDamage(amount: int):
	currHealth = max(0, currHealth - amount)
	healthChanged.emit(currHealth)

func useStamina(amount: int):
	currStamina = max(0, currStamina - amount)
	staminaChanged.emit(currStamina)

func increaseHealth(amount: int):
	currHealth = min(maxHealth, currHealth + amount)
	healthChanged.emit(currHealth)

func increaseStamina(amount: int):
	currStamina = min(maxStamina, currStamina + amount)
	staminaChanged.emit(currStamina)
