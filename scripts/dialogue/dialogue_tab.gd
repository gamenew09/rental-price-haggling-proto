class_name DialogueTab
extends Control

signal option_chosen(index: int, label: String)

@export var option_scene: PackedScene
@export var haggle_scene: PackedScene

@export var person: Person:
	get():
		return person
	set(x):
		person = x
		
		_on_person_updated.call_deferred()

func _on_person_updated():
	if !person:
		%DialoguePersonFirstName.text = ""
		%DialoguePersonImage.texture = null
		return
	
	%DialoguePersonFirstName.text = person.first_name
	%DialoguePersonImage.texture = person.photo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func show_dialogue(line: String, options: Array[String]) -> void:
	# NOTE: This is a rich text label!
	%DialogueText.text = line
	
	for child in %OptionsContainer.get_children():
		child.queue_free()
	
	for i in options.size():
		var option := options[i]
		
		var option_inst: Control
		if option == "HAGGLE":
			var haggle_opt := haggle_scene.instantiate() as HaggleChoice
			haggle_opt.confirmed.connect(
				func():
					option_chosen.emit(i, option)
			)
			option_inst = haggle_opt
		else:
			var button := option_scene.instantiate() as Button
			button.text = option
			button.pressed.connect(
				func():
					option_chosen.emit(i, option)
			)
			option_inst = button
		option_inst.name = str(i)
		%OptionsContainer.add_child(option_inst)
