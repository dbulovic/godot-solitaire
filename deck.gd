extends Sprite2D
signal next_deck_card

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if get_rect().has_point(to_local(event.position)):
			if not BoardInfo.deck.is_empty():
				BoardInfo.pileD.append(BoardInfo.deck.pop_at(0))
				next_deck_card.emit()
				if BoardInfo.deck.is_empty(): 
					texture = load('res://PNG-cards-1.3/empty.png')
			else:
				for i in BoardInfo.pileD.size():
					BoardInfo.deck.append(BoardInfo.pileD.pop_at(0))
				BoardInfo.pileD.clear()
				if not BoardInfo.deck.is_empty(): 
					texture = load('res://PNG-cards-1.3/back.png')
				next_deck_card.emit()


func _on_board_board_setup_finished() -> void:
	if BoardInfo.deck.is_empty(): 
		texture = load('res://PNG-cards-1.3/empty.png')
	else: 
		texture = load('res://PNG-cards-1.3/back.png')
