extends Node2D

var speed = 400
var damage = 25
var direction = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += direction * speed * delta


func _on_area_2d_area_entered(area: Area2D) -> void:
	var enemy = area.get_parent()
	if enemy.has_method("take_damage"):
		enemy.take_damage(damage)
		queue_free()
