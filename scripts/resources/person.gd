class_name Person
extends Resource

@export var first_name: String
@export var last_name: String
@export var photo: Texture2D

@export_category("Dialogue")
@export var dialogue_set: PersonDialogueSet

@export_category("History")
@export var driving_history: Array[PersonDrivingHistory]
