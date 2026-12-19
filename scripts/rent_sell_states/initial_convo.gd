@tool
extends BaseRentSellState

func _on_state_entered() -> void:
	var person := GlobalState.current_person
	
	dialogue.person = person
	dialogue.show_dialogue(person.dialogue_set.intro.pick_random(), [
		"Alright! Let me check your Driver's License first!",
		"Nope, get the hell out of my rental place."
	])
	dialogue.option_chosen.connect(_on_option_chosen)

func _on_state_exited() -> void:
	dialogue.option_chosen.disconnect(_on_option_chosen)

func _on_option_chosen(id: int, label: String, number_amount: int):
	if id == 0:
		main.send_state_event("advance_dialogue")
	else:
		main.send_state_event("reject")
