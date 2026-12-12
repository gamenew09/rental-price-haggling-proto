class_name PersonLookupTab
extends Control

@export var person: Person:
	get():
		return person
	set(x):
		person = x
		
		_on_person_updated.call_deferred()

func _on_person_updated() -> void:
	if person == null:
		return
		
	%FullNameLabel.text = "%s %s" % [person.first_name, person.last_name]
	%ProfileTextureRect.texture = person.photo

func _ready() -> void:
	if person != null:
		_on_person_updated()
