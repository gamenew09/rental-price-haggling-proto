extends Control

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
	dialogue.person = person
	dialogue.show_dialogue(person.dialogue_set.intro.pick_random(), [
		"Alright! Let me check your Driver's License first!",
		"Nope, get the hell out of my rental place."
	])

func _ready() -> void:
	GlobalState.current_person = _pick_new_person()
	
	_start_dialogue()
