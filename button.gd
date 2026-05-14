extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Playing"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	

func _on_board_game_over() -> void:
	text = "Victory"

func _on_board_game_started() -> void:
	text = "Playing"
