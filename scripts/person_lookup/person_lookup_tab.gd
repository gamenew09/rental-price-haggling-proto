class_name PersonLookupTab
extends Control

@export var accident_history_entry_scene: PackedScene

@export var person: Person:
	get():
		return person
	set(x):
		person = x
		
		_on_person_updated.call_deferred()

func _clear_history_containers():
	for child in %DrivingHistoryContainer.get_children():
		child.queue_free()

func _on_person_updated() -> void:
	_clear_history_containers()
	
	if person == null:
		return
		
	%FullNameLabel.text = "%s %s" % [person.first_name, person.last_name]
	%ProfileTextureRect.texture = person.photo
	
	for history in person.driving_history:
		if history is AccidentPersonDrivingHistory:
			var ui_entry = accident_history_entry_scene.instantiate()
			ui_entry.history_entry = history
			%DrivingHistoryContainer.add_child(ui_entry)

func _ready() -> void:
	if person != null:
		_on_person_updated()
