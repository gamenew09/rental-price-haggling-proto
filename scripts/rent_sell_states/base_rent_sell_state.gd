@abstract
@tool
class_name BaseRentSellState
extends AtomicState

@onready var main: PrototypeMain = $"../../../"
var dialogue: DialogueTab:
	get():
		return main.dialogue
