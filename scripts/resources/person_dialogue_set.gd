class_name PersonDialogueSet
extends Resource

@export_category("Renting")
## Said when Player starts the Rental Dialogue
@export var intro: Array[String]
## Said when the Player refuses to rent to the Person.
@export var refused_to_rent: Array[String]
## Said when the rental algorithm decides to want the Person to ask for a lower price.
@export var haggle_down: Array[String]
## Said when the rental algorithm decides to want the Person to ask for a lower price because
## the player went over the max the Person is fine with.
@export var haggle_down_extreme: Array[String]
## Said when the rental algorithm allows the Person to rent at the price agreed to by both
## parties.
@export var accept_rental: Array[String]
## Said when the Person's Annoyance/Anger meter reaches full.
## Person goes away.
@export var refusing_to_rent_annoyance: Array[String]
