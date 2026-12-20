
class_name Hand
extends Node2D

@export var handRadius: int = 1000
@export var cardAngle: float = -90
@export var angleLimit: float = 25
@export var maxSpread: float = 5

@onready var testCard = $TestCard
@onready var debugShape: CollisionShape2D = $DebugShape

var hand: Array = []
var touched: Array = []
var currentIndex: int = -1

func add_card(card: Node2D):
	hand.push_back(card)
	add_child(card)
	card.mouse_entered.connect(_handle_card_touched)
	card.mouse_exited.connect(_handle_card_untouched)
	reposition_cards()

func remove_card(index: int) -> Node2D:
	var removedCard = hand[index]
	hand.remove_at(index)
	touched.remove_at(touched.find(removedCard))
	remove_child(removedCard)
	reposition_cards()
	return removedCard

func reposition_cards():
	var cardSpread = min(angleLimit / hand.size(), maxSpread)
	var currentAngle = -(cardSpread * (hand.size() - 1))/2 - 90
	for card in hand:
		_update_card_transform(card, currentAngle)
		currentAngle += cardSpread

func get_card_position(angleDeg: float):
	var x: float = handRadius * cos(deg_to_rad(angleDeg))
	var y: float = handRadius * sin(deg_to_rad(angleDeg))
	
	return Vector2(int(x), int(y))

func _update_card_transform(card: Node2D, angle_in_drag: float):
	card.set_position(get_card_position(angle_in_drag))
	card.set_rotation(deg_to_rad(angle_in_drag + 90))
	

func _handle_card_touched(card: Node2D):
	touched.push_back(card)

func _handle_card_untouched(card: Node2D):
	touched.remove_at(touched.find(card))

func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click")  && currentIndex > 0:
		var card = remove_card(currentIndex)
		currentIndex = -1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for card in hand:
		currentIndex = -1
		card.unhighlight()
		
	if !touched.is_empty():
		var highestIndex: int = -1
		for touchedCard in touched:
			highestIndex = max(highestIndex, hand.find(touchedCard))
			if highestIndex >= 0 && highestIndex < hand.size():
				hand[highestIndex].highlight()
				currentIndex = highestIndex

	if (debugShape.shape as CircleShape2D).radius != handRadius:
		(debugShape.shape as CircleShape2D).set_radius(handRadius)
	
	testCard.set_position(get_card_position(cardAngle))
	testCard.set_rotation(deg_to_rad(cardAngle + 90))
