extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = load('res://PNG-cards-1.3/empty.png')

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func set_card_on_top():
	if BoardInfo.pileD.is_empty():
		texture = load('res://PNG-cards-1.3/empty.png')
	else:
		var card = BoardInfo.pileD[-1]
		texture = load(BoardInfo.getPNGFileFromCard(card))

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()):
				BoardInfo.move.append([7,99])

func _on_deck_next_deck_card() -> void:
	set_card_on_top()

func _on_board_board_setup_finished() -> void:
	set_card_on_top()
