extends Node

@onready var inventory: Control = $"../playerHud/inventory"

var Items: Array = []

func addItem(item):
	Items.append(item)
	inventory.update(Items)
	
func removeItem(item):
	Items.erase(item)
	inventory.update(Items)
	
