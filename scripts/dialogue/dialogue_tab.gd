class_name DialogueTab
extends Control

signal option_chosen(index: int, label: String, number_value: int)
signal scan_drivers_license_pressed()

@export var option_scene: PackedScene
@export var haggle_scene: PackedScene

const HAGGLE_CONVO_OPTION := "HAGGLE"

@export var person: Person:
	get():
		return person
	set(x):
		person = x
		
		_on_person_updated.call_deferred()

func _ready() -> void:
	scan_drivers_license_visible = false

var scan_drivers_license_visible:
	get():
		return %ScanDriversLicenseButton.visible
	set(x):
		%ScanDriversLicenseButton.visible = x

func _on_person_updated():
	if !person:
		%DialoguePersonFirstName.text = ""
		%DialoguePersonImage.texture = null
		return
	
	%DialoguePersonFirstName.text = person.first_name
	%DialoguePersonImage.texture = person.photo

func show_dialogue(line: String, options: Array[String]) -> void:
	# NOTE: This is a rich text label!
	%DialogueText.text = line
	
	for child in %OptionsContainer.get_children():
		child.queue_free()
	
	for i in options.size():
		var option := options[i]
		
		var option_inst: Control
		if option == HAGGLE_CONVO_OPTION:
			var haggle_opt := haggle_scene.instantiate() as HaggleChoice
			haggle_opt.confirmed.connect(
				func():
					option_chosen.emit(i, option, haggle_opt.value)
			)
			option_inst = haggle_opt
		else:
			var button := option_scene.instantiate() as Button
			button.text = option
			button.pressed.connect(
				func():
					option_chosen.emit(i, option, 0)
			)
			option_inst = button
		option_inst.name = str(i)
		%OptionsContainer.add_child(option_inst)


func _on_scan_drivers_license_button_pressed() -> void:
	scan_drivers_license_pressed.emit()
