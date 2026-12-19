class_name PrototypeMain
extends Control

enum SellingRentalState { INACTIVE, INITIAL_CONVO, WAITING_FOR_PLAYER_FINAL_ANSWER, SOLD, REJECTED }

var selling_rental_state := SellingRentalState.INACTIVE

@export var people: Array[Person]
@export var person_lookup_tab_scene: PackedScene

@onready var tab_container = %TabContainer
@onready var dialogue: DialogueTab = %Dialogue

var person_lookup_tab: PersonLookupTab

func pick_new_person() -> Person:
	# In the future, this probably will be more thoughtfully picked.
	return people.pick_random()

func set_person_lookup(person: Person) -> void:
	if !person:
		if person_lookup_tab:
			person_lookup_tab.queue_free()
			person_lookup_tab = null
		return
	
	if person_lookup_tab:
		person_lookup_tab.person = person
		return
	
	person_lookup_tab = person_lookup_tab_scene.instantiate()
	person_lookup_tab.person = person
	tab_container.add_child(person_lookup_tab)
	
func send_state_event(event: StringName) -> void:
	%StateChart.send_event(event)

func _ready() -> void:
	GlobalState.current_person = pick_new_person()
	
	send_state_event.call_deferred(&"start_convo")

func _on_dialogue_option_chosen(index: int, label: String, number_value: int) -> void:
	print(index, " ", label, " ", number_value)

func _on_dialogue_scan_drivers_license_pressed() -> void:
	set_person_lookup(GlobalState.current_person)
