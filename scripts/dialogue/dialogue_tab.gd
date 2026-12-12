class_name DialogueTab
extends Control

@export var option_scene: PackedScene

@export var person: Person:
	get():
		return person
	set(x):
		person = x
		
		_on_person_updated.call_deferred()

func _on_person_updated():
	if !person:
		%DialoguePersonFirstName.text = ""
		return
	
	
	%DialoguePersonFirstName.text = person.first_name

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
		
		if option == "HAGGLE":
			pass
		else:
			var option_inst := option_scene.instantiate() as Button
			option_inst.text = option
			option_inst.name = str(i)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
