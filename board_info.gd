extends Node

var deck_full = Array(["1s","2s","3s","4s","5s","6s","7s","8s","9s","0s","js","qs","ks",
				  "1h","2h","3h","4h","5h","6h","7h","8h","9h","0h","jh","qh","kh",
				  "1d","2d","3d","4d","5d","6d","7d","8d","9d","0d","jd","qd","kd",
				  "1c","2c","3c","4c","5c","6c","7c","8c","9c","0c","jc","qc","kc"])
				
var deck = Array([])
var pileD = Array([])

var pile0 = Array([])
var pile0v
var pile1 = Array([])
var pile1v
var pile2 = Array([])
var pile2v
var pile3 = Array([])
var pile3v
var pile4 = Array([])
var pile4v
var pile5 = Array([])
var pile5v
var pile6 = Array([])
var pile6v

var diamond_pile = Array([])
var club_pile = Array([])
var spade_pile = Array([])
var heart_pile = Array([])

var move = Array([])

func getPileFromPileNumber(number: int):
	if number == 0:
		return pile0
	elif number == 1:
		return pile1
	elif number == 2:
		return pile2
	elif number == 3:
		return pile3
	elif number == 4:
		return pile4
	elif number == 5:
		return pile5
	elif number == 6:
		return pile6

func getFinalPileFromSuit(suit: String):
	if suit == "heart" or suit == "h":
		return heart_pile
	if suit == "spade" or suit == "s":
		return spade_pile
	if suit == "club" or suit == "c":
		return club_pile
	if suit == "diamond" or suit == "d":
		return diamond_pile
		
func getPNGFileFromCard(card: String):
	if card.ends_with("s"):
		card = card.replace("s","_of_spades")
	elif card.ends_with("h"):
		card = card.replace("h","_of_hearts")
	elif card.ends_with("d"):
		card = card.replace("d","_of_diamonds")
	elif card.ends_with("c"):
		card = card.replace("c","_of_clubs")
	
	if card.begins_with("j"):
		card = card.replace("j","jack")
		card = card + "2" 
	elif card.begins_with("q"):
		card = card.replace("q","queen")
		card = card + "2"
	elif card.begins_with("k"):
		card = card.replace("k","king")
		card = card + "2"
	elif card.begins_with("1"):
		card = card.replace("1","ace")
	elif card.begins_with("0"):
		card = card.replace("0","10")
		
	return "res://PNG-cards-1.3/" + card + ".png"
	
func changePileVisibleIndex(pile: int, order: int):
	if pile == 0:
		if order - 1 >= 0 and order - 1 < pile0v:
			pile0v = order - 1
	elif pile == 1:
		if order - 1 >= 0 and order - 1 < pile1v:
			pile1v = order - 1
	elif pile == 2:
		if order - 1 >= 0 and order - 1 < pile2v:
			pile2v = order - 1
	elif pile == 3:
		if order - 1 >= 0 and order - 1 < pile3v:
			pile3v = order - 1
	elif pile == 4:
		if order - 1 >= 0 and order - 1 < pile4v:
			pile4v = order - 1
	elif pile == 5:
		if order - 1 >= 0 and order - 1 < pile5v:
			pile5v = order - 1
	elif pile == 6:
		if order - 1 >= 0 and order - 1 < pile6v:
			pile6v = order - 1
			
func getPileVisibleIndexFromPileNumber(pile: int):
	if pile == 0:
		return pile0v
	elif pile == 1:
		return pile1v
	elif pile == 2:
		return pile2v
	elif pile == 3:
		return pile3v
	elif pile == 4:
		return pile4v
	elif pile == 5:
		return pile5v
	elif pile == 6:
		return pile6v
			
func clear_piles():
	deck.clear()
	pileD.clear()

	pile0.clear()
	pile1.clear()
	pile2.clear()
	pile3.clear()
	pile4.clear()
	pile5.clear()
	pile6.clear()

	diamond_pile.clear()
	club_pile.clear()
	spade_pile.clear()
	heart_pile.clear()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
