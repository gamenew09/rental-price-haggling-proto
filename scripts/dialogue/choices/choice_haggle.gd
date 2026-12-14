class_name HaggleChoice
extends HBoxContainer

@export var default_value: float

signal confirmed()

var value: float:
	get():
		return amount_spin_box.value
	set(x):
		amount_spin_box.value = x

@onready var amount_spin_box: SpinBox = %AmountSpinBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	amount_spin_box.value = default_value


func _on_confirm_button_pressed() -> void:
	confirmed.emit()
