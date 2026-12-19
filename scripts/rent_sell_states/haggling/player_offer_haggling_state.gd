@tool
extends BaseHagglingState

func _on_state_entered() -> void:
	var person := GlobalState.current_person
	
	dialogue.person = person
	dialogue.scan_drivers_license_visible = true
	dialogue.show_dialogue(person.dialogue_set.intro.pick_random(), [
		DialogueTab.HAGGLE_CONVO_OPTION,
		"Alright! Looks like we can offer the rental at $%s!" % [ haggling_rent_amount ],
		"Nope, get the hell out of my rental place.",
		#"Give me one second!" # I won't include it here as this only is needed when there is a game outside of the dialogue.
	])
	dialogue.option_chosen.connect(_on_option_chosen)

func _on_state_exited() -> void:
	dialogue.option_chosen.disconnect(_on_option_chosen)

func _on_option_chosen(id: int, label: String, number_amount: int):
	if id == 0:
		haggling_rent_amount = number_amount
		main.send_state_event("offer_amount")
	elif id == 1:
		main.send_state_event("offer_amount")
	elif id == 2:
		main.send_state_event("reject")
