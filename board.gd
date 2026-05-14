extends Node2D

signal board_setup_finished
signal game_started
signal game_over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialSetUp()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not BoardInfo.move.is_empty():
		var order = 0
		var pile = 0
		for i in BoardInfo.move:
			if order <= i[1]:
				order = i[1]
				pile = i[0]
		print_debug(pile, order)
		play_move(pile, order)
		BoardInfo.move.clear()
		check_game_finished()

func initialSetUp():
	BoardInfo.clear_piles()
	for c in BoardInfo.deck_full:
		BoardInfo.deck.append(c)
	BoardInfo.deck.shuffle()
	
	BoardInfo.pile0.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
	BoardInfo.pile0v = 0
	for i in 2:
		BoardInfo.pile1.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile1v = 1
	for i in 3:
		BoardInfo.pile2.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile2v = 2
	for i in 4:
		BoardInfo.pile3.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile3v = 3
	for i in 5:
		BoardInfo.pile4.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile4v = 4
	for i in 6:
		BoardInfo.pile5.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile5v = 5
	for i in 7:
		BoardInfo.pile6.append(BoardInfo.deck.pop_at(randi()%BoardInfo.deck.size()))
		BoardInfo.pile6v = 6
		
	print_debug(BoardInfo.pile0)
	print_debug(BoardInfo.pile1)
	print_debug(BoardInfo.pile2)
	print_debug(BoardInfo.pile3)
	print_debug(BoardInfo.pile4)
	print_debug(BoardInfo.pile5)
	print_debug(BoardInfo.pile6)
	
	game_started.emit()
	board_setup_finished.emit()
	
func play_move(pile, order: int):
	if pile in ["h","s","c","d"]:
		if check_final_pile_move(pile):
			board_setup_finished.emit()
		return
		
	if pile == 7:
		if check_open_pile_move():
			board_setup_finished.emit()
		return

	if BoardInfo.getPileFromPileNumber(pile).is_empty(): return
	if BoardInfo.getPileVisibleIndexFromPileNumber(pile) > order: return
	var pile_array = BoardInfo.getPileFromPileNumber(pile)
	if pile_array.size()-1 == order:
		if check_suit_piles(pile, order): 
			BoardInfo.changePileVisibleIndex(pile, order)
			board_setup_finished.emit()
			return
	if check_move(pile, order): 
		BoardInfo.changePileVisibleIndex(pile, order)
		board_setup_finished.emit()
		return
	
func check_suit_piles(pile: int, order: int):
	var numStrings = Array(["1","2","3","4","5","6","7","8","9"])
	var card = BoardInfo.getPileFromPileNumber(pile)[order]
	var fpile = BoardInfo.getFinalPileFromSuit(card[1])
	if fpile.is_empty():
		if card[0] == "1":
			fpile.append(BoardInfo.getPileFromPileNumber(pile).pop_at(order))
			return true
		return false
	if fpile.back()[0] in numStrings and card[0] in numStrings and fpile.back()[0].to_int() + 1 == card[0].to_int() and card[0] != "1":
		fpile.append(BoardInfo.getPileFromPileNumber(pile).pop_at(order))
		return true
	if ((fpile.back()[0] == "9" and card[0] == "0") or (fpile.back()[0] == "0" and card[0] == "j") or 
		(fpile.back()[0] == "j" and card[0] == "q") or (fpile.back()[0] == "q" and card[0] == "k")):
		fpile.append(BoardInfo.getPileFromPileNumber(pile).pop_at(order))
		return true
	return false
	
func check_move(pile: int, order: int):
	var card = BoardInfo.getPileFromPileNumber(pile)[order]
	for i in 7:
		if i == pile: continue
		var cardTo = null
		if not BoardInfo.getPileFromPileNumber(i).is_empty():
			cardTo = BoardInfo.getPileFromPileNumber(i).back()
		if compare_cards(card, cardTo):
			for index in range(order, BoardInfo.getPileFromPileNumber(pile).size()):
				BoardInfo.getPileFromPileNumber(i).append(BoardInfo.getPileFromPileNumber(pile).pop_at(order))
			return true
	return false
		
func compare_cards(card: String, cardTo):
	if cardTo == null:
		if card[0] == "k":
			return true
		else: return false
	var numStrings = Array(["1","2","3","4","5","6","7","8","9"])
	if (card[0] in numStrings and cardTo[0] in numStrings and card[0].to_int()+1 == cardTo[0].to_int()
		and ((cardTo[1] in ['h', 'd'] and card[1] in ['c', 's']) or 
			 (cardTo[1] in ['c', 's'] and card[1] in ['d', 'h']))):
		return true
	if (((card[0] == "9" and cardTo[0] == "0") or (card[0] == "0" and cardTo[0] == "j") or 
		(card[0] == "j" and cardTo[0] == "q") or (card[0] == "q" and cardTo[0] == "k"))
		and ((cardTo[1] in ['h', 'd'] and card[1] in ['c', 's']) or 
			 (cardTo[1] in ['c', 's'] and card[1] in ['d', 'h']))):
		return true
	return false
	
func check_open_pile_move():
	var numStrings = Array(["1","2","3","4","5","6","7","8","9"])
	if BoardInfo.pileD.is_empty(): return false
	var card = BoardInfo.pileD.back()
	var fpile = BoardInfo.getFinalPileFromSuit(card[1])
	if fpile.is_empty():
			if card[0] == "1":
				fpile.append(BoardInfo.pileD.pop_back())
				return true
	elif fpile.back()[0] in numStrings and card[0] in numStrings and fpile.back()[0].to_int() + 1 == card[0].to_int() and card[0] != "1":
		fpile.append(BoardInfo.pileD.pop_back())
		return true
	elif ((fpile.back()[0] == "9" and card[0] == "0") or (fpile.back()[0] == "0" and card[0] == "j") or 
		(fpile.back()[0] == "j" and card[0] == "q") or (fpile.back()[0] == "q" and card[0] == "k")):
		fpile.append(BoardInfo.pileD.pop_back())
		return true
	
	for i in 7:
		var cardTo = null
		if not BoardInfo.getPileFromPileNumber(i).is_empty():
			cardTo = BoardInfo.getPileFromPileNumber(i).back()
		if compare_cards(card, cardTo):
			BoardInfo.getPileFromPileNumber(i).append(BoardInfo.pileD.pop_back())
			return true
	return false
	
func check_final_pile_move(suit: String):
	if BoardInfo.getFinalPileFromSuit(suit).is_empty(): return false
	var card = BoardInfo.getFinalPileFromSuit(suit).back()
	
	for i in 7:
		var cardTo = null
		if not BoardInfo.getPileFromPileNumber(i).is_empty():
			cardTo = BoardInfo.getPileFromPileNumber(i).back()
		if compare_cards(card, cardTo):
			BoardInfo.getPileFromPileNumber(i).append(BoardInfo.getFinalPileFromSuit(suit).pop_back())
			return true
	return false
	
func check_game_finished():
	if (not BoardInfo.club_pile.is_empty() and not BoardInfo.diamond_pile.is_empty() and 
	not BoardInfo.heart_pile.is_empty() and not BoardInfo.spade_pile.is_empty() and
	BoardInfo.club_pile.back() == "kc" and BoardInfo.diamond_pile.back() == "kd" and 
	BoardInfo.heart_pile.back() == "kh" and BoardInfo.spade_pile.back() == "ks"):
		game_over.emit()
	

func _on_board_setup_finished() -> void:
	pass # Replace with function body.


func _on_new_game_button_pressed() -> void:
	initialSetUp()
