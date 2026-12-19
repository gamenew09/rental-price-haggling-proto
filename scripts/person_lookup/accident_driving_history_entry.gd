extends PanelContainer

var history_entry: AccidentPersonDrivingHistory:
	get():
		return history_entry
	set(x):
		history_entry = x
		
		_update_history_entry_ui.call_deferred()
		
func _update_history_entry_ui() -> void:
	%SeverityLabel.text = AccidentPersonDrivingHistory.AccidentSeverity.find_key(history_entry.concluded_severity)
	%DescriptionLabel.text = history_entry.description
	%DateTimeLabel.text = Time.get_date_string_from_unix_time(history_entry.datetime)
