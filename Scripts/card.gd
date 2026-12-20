@tool
class_name Card
extends Node2D

signal mouse_entered(card: Card)
signal mouse_exited(card: Card)

@export var cardName: String = "Card Name"
@export var cardDescription: String = "Card Description"
@export var cardCost: int = 1
@export var cardImage: Sprite2D

@onready var baseSprite: Sprite2D = $CardBaseSprite
@onready var costLabel: Label = $CostDisplay/CostLabel
@onready var nameLabel: Label = $CardName/NameLabel
@onready var descriptionLabel: Label = $DescriptionLabel

func _ready() -> void:
	set_card_values(cardCost, cardName, cardDescription)

func set_card_values(_cost: int, _name: String, _description: String):
	cardName = _name
	cardDescription = _description
	cardCost = _cost
	
	_update_graphics()

func _update_graphics():
	if costLabel.get_text() != str(cardCost):
		costLabel.set_text(str(cardCost))
	if nameLabel.get_text() != cardName:
		nameLabel.set_text(cardName)
	if descriptionLabel.get_text() != cardDescription:
		descriptionLabel.set_text(cardDescription)

func highlight():
	baseSprite.set_modulate(Color(1, 0.5, 0.1, 1))

func unhighlight():
	baseSprite.set_modulate(Color(1,1,1,1))

func activate():
	pass

func _process(delta):
	_update_graphics()

func _on_area_2d_mouse_entered():
	mouse_entered.emit(self)


func _on_area_2d_mouse_exited():
	mouse_exited.emit(self)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	pass # Replace with function body.
