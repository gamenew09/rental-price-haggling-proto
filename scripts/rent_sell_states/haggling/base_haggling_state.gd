@tool
class_name BaseHagglingState
extends AtomicState

@onready var main: PrototypeMain = $"../../../../"
var dialogue: DialogueTab:
	get():
		return main.dialogue

var base_rent_amount: int:
	get():
		return GlobalState.base_rent_amount
	set(x):
		GlobalState.base_rent_amount = x
var haggling_rent_amount: int:
	get():
		return GlobalState.haggling_rent_amount
	set(x):
		GlobalState.haggling_rent_amount = x
