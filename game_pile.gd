extends Sprite2D

var pile: int
var order: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var num = name.erase(0,4)
	if num.length() == 1:
		pile = num.to_int()
		order = 0
	else:
		pile = get_parent().name.erase(0,4).to_int()
		order = num.to_int()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func set_card_texture():
	if pile == 0: 
		decode_and_set_card(BoardInfo.pile0, BoardInfo.pile0v)
	elif pile == 1:
		decode_and_set_card(BoardInfo.pile1, BoardInfo.pile1v)
	elif pile == 2:
		decode_and_set_card(BoardInfo.pile2, BoardInfo.pile2v)
	elif pile == 3:
		decode_and_set_card(BoardInfo.pile3, BoardInfo.pile3v)
	elif pile == 4:
		decode_and_set_card(BoardInfo.pile4, BoardInfo.pile4v)
	elif pile == 5:
		decode_and_set_card(BoardInfo.pile5, BoardInfo.pile5v)
	elif pile == 6:
		decode_and_set_card(BoardInfo.pile6, BoardInfo.pile6v)
		
func decode_and_set_card(pile_array: Array, pile_v: int):
	if pile_array.size() == 0 and order == 0:
		texture = load("res://PNG-cards-1.3/empty.png")
	elif pile_array.size() <= order:
		texture = null
	elif pile_v > order:
		texture = load("res://PNG-cards-1.3/back.png")
	else:
		texture = load(BoardInfo.getPNGFileFromCard(pile_array[order]))

func _on_board_board_setup_finished() -> void:
	set_card_texture()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()):
				BoardInfo.move.append([pile,order])
				
				
