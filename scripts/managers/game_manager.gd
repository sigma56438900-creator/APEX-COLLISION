extends Node

signal state_changed(previous_state: State, new_state: State)

enum State {
	MENU,
	GARAGE,
	RACING,
	PAUSED,
	FINISHED
}

var current_state: State = State.MENU


func start_race() -> void:
	_change_state(State.RACING)
	get_tree().paused = false


func open_garage() -> void:
	get_tree().paused = false
	_change_state(State.GARAGE)


func pause_race() -> void:
	if current_state != State.RACING:
		return

	_change_state(State.PAUSED)
	get_tree().paused = true


func resume_race() -> void:
	if current_state != State.PAUSED:
		return

	get_tree().paused = false
	_change_state(State.RACING)


func finish_race() -> void:
	get_tree().paused = false
	_change_state(State.FINISHED)


func return_to_menu() -> void:
	get_tree().paused = false
	_change_state(State.MENU)


func _change_state(new_state: State) -> void:
	if current_state == new_state:
		return

	var previous_state := current_state
	current_state = new_state
	state_changed.emit(previous_state, current_state)
