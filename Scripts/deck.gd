extends Node2D

@onready var attackScene = preload("res://Scenes/attack_card.tscn")
@onready var defenceScene = preload("res://Scenes/defend_card.tscn")

@onready var hand: Hand = $CanvasLayer/Hand

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_button_pressed() -> void:
	var attackCard = attackScene.instantiate()
	hand.add_card(attackCard)
	

func _on_button_2_pressed() -> void:
	var defenceCard = defenceScene.instantiate()
	hand.add_card(defenceCard)
