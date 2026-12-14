extends Control

enum SellingRentalState { INACTIVE, INITIAL_CONVO, WAITING_FOR_PLAYER_FINAL_ANSWER, SOLD, REJECTED }

var selling_rental_state := SellingRentalState.INACTIVE

@export var people: Array[Person]
@export var person_lookup_tab_scene: PackedScene

@onready var tab_container = %TabContainer
@onready var dialogue: DialogueTab = %Dialogue

var person_lookup_tab: PersonLookupTab

func _pick_new_person() -> Person:
	# In the future, this probably will be more thoughtfully picked.
	return people.pick_random()

func _set_person_lookup(person: Person) -> void:
	if !person:
		if person_lookup_tab:
			person_lookup_tab.queue_free()
			person_lookup_tab = null
		return
	
	if person_lookup_tab:
		person_lookup_tab.person = person
		return
	
	person_lookup_tab = person_lookup_tab_scene.instantiate()
	tab_container.add_child(person_lookup_tab)

func _start_dialogue() -> void:
	var person := GlobalState.current_person
	
	selling_rental_state = SellingRentalState.INITIAL_CONVO
	
	dialogue.person = person
	dialogue.show_dialogue(person.dialogue_set.intro.pick_random(), [
		"Alright! Let me check your Driver's License first!",
		"Nope, get the hell out of my rental place."
	])

func _ready() -> void:
	GlobalState.current_person = _pick_new_person()
	
	_start_dialogue()

func _handle_initial_convo_resp(index: int, label: String):
	if index == 0:
		# TODO: Allow Player to scan id and lookup Person.
		pass
	else:
		# TODO: Set state to REJECTED
		pass
		

func _on_dialogue_option_chosen(index: int, label: String) -> void:
	match selling_rental_state:
		SellingRentalState.INITIAL_CONVO:
			_handle_initial_convo_resp(index, label)
