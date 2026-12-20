extends PathFollow2D

@export var speed = 50
@onready var enemyNav = $NavigationAgent2D

var maxHealth = 100
var currentHealth = 100
@onready var healthBar: ProgressBar = $HealthBar

func take_damage(amount):
	currentHealth -= amount
	update_health_bar()
	
	if currentHealth <= 0:
		queue_free()
		

func update_health_bar():
	healthBar.value = currentHealth


func _ready() -> void:
	loop = false
	add_to_group("enemies")

func _process(delta: float) -> void:
	progress += speed * delta
	#take_damage(20*delta)
	
	if progress_ratio >= 1.0:
		queue_free()

	
	#position.x += enemySpeed * delta
	
