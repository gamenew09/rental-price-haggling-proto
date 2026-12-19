@tool
extends BaseHagglingState


func _on_state_entered() -> void:
	# TODO: Need to decide if haggling_rent_amount will be acted on by the Person with one of the
	#		following actions:
	#		  a) Accept the rent amount without any fruther haggling.
	#		  b) Haggle back
	#		  c) Outright refuse and leave the convo.
	
	# Event to have Person haggle back: haggle_back
	# Event to when the Person accepts: sold
	# Event to when the Preson outright refuses: reject
	#	(will change to distinguish between player and person)
	
	pass # Replace with function body.


func _on_state_exited() -> void:
	# I don't think this'll be needed, but leaving it for now.
	pass # Replace with function body.
