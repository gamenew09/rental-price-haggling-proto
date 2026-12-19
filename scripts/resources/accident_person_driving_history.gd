class_name AccidentPersonDrivingHistory
extends PersonDrivingHistory

enum AccidentSeverity { Minor, Major, Fatal }

## The description of the accident.
@export var description: String
## How bad was the accident deemed to be.
@export var concluded_severity: AccidentSeverity
