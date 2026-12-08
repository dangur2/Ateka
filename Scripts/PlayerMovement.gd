extends CharacterBody2D

const SPEED = 100.0
@onready var animation_player: AnimationPlayer = $Sprite2D/AnimationPlayer
@onready var stats: Node = $stats
@onready var health_stamina: Control = $"playerHud/health stamina"

func _ready():
	stats.healthChanged.connect(health_stamina.updateHealth)
	stats.staminaChanged.connect(health_stamina.updateStamina)
	health_stamina.updateHealth(stats.currHealth)
	health_stamina.updateStamina(stats.currStamina)
	
func _physics_process(delta):
	var direction := Input.get_vector("walkLeft", "walkRight","walkUp","walkDown")
	velocity = direction * SPEED
	
	if direction.x > 0:
		animation_player.play("walkRight")
	elif direction.x < 0:
		animation_player.play("walkLeft")
	elif direction.y > 0:
		animation_player.play("walkDown")
	elif direction.y < 0:
		animation_player.play("walkUp")
	else:
		animation_player.play("idle")
	move_and_slide()
