extends Sprite2D

var suit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_suit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func set_suit():
	suit = name.erase(name.length()-5,5)

func set_top_card_texture():
	if BoardInfo.getFinalPileFromSuit(suit).is_empty():
		texture = load("res://PNG-cards-1.3/empty_"+suit+'.png')
	else:
		texture = load(BoardInfo.getPNGFileFromCard(BoardInfo.getFinalPileFromSuit(suit)[-1]))

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()):
				BoardInfo.move.append([suit[0],99])
				
func _on_board_board_setup_finished() -> void:
	set_top_card_texture()
