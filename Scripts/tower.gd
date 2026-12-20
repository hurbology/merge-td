extends Node2D

var projectileScene = preload("res://Scenes/projectile.tscn")

var fireRate: float = 1.0
var fireTimer: float = 0.0
var fireRange = 300

var targetEnemy = null

func _physics_process(delta: float) -> void:
	target_closest_enemy()
	
	fireTimer -= delta
	
	if fireTimer <= 0 and targetEnemy != null:
		shoot()
		fireTimer = fireRate

func shoot():
	if targetEnemy == null:
		return
	
	var projectile = projectileScene.instantiate()
	projectile.position = global_position
	projectile.direction = (targetEnemy.global_position - global_position).normalized()
	get_tree().get_current_scene().add_child(projectile)

func target_closest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemies")
	
	if enemies.size() == 0:
		targetEnemy = null
		return
	
	var closestDistance = INF
	targetEnemy = null
	
	for e in enemies:
		if not is_instance_valid(e):
			continue
		
		var distance = global_position.distance_to(e.global_position)
		
		if distance < fireRange and distance < closestDistance:
			closestDistance = distance
			targetEnemy = e
	
	
