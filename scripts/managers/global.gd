extends Node

signal graphics_quality_changed(quality: int)
signal steering_sensitivity_changed(value: float)
signal master_volume_changed(value: float)

enum GraphicsQuality {
	LOW,
	MEDIUM,
	HIGH
}

var graphics_quality: GraphicsQuality = GraphicsQuality.MEDIUM
var steering_sensitivity: float = 1.0
var master_volume: float = 1.0


func _ready() -> void:
	_setup_input_map()
	_apply_master_volume()


func set_graphics_quality(value: GraphicsQuality) -> void:
	graphics_quality = value
	graphics_quality_changed.emit(graphics_quality)


func set_steering_sensitivity(value: float) -> void:
	steering_sensitivity = clampf(value, 0.25, 2.0)
	steering_sensitivity_changed.emit(steering_sensitivity)


func set_master_volume(value: float) -> void:
	master_volume = clampf(value, 0.0, 1.0)
	_apply_master_volume()
	master_volume_changed.emit(master_volume)


func _apply_master_volume() -> void:
	var bus_index := AudioServer.get_bus_index("Master")
	if bus_index >= 0:
		AudioServer.set_bus_volume_linear(bus_index, master_volume)


func _setup_input_map() -> void:
	_add_key_binding(&"accelerate", KEY_W)
	_add_key_binding(&"brake", KEY_S)
	_add_key_binding(&"steer_left", KEY_A)
	_add_key_binding(&"steer_right", KEY_D)
	_add_key_binding(&"handbrake", KEY_SPACE)
	_add_key_binding(&"nitro", KEY_N)
	_add_key_binding(&"reset_car", KEY_R)
	_add_key_binding(&"repair_car", KEY_T)
	_add_key_binding(&"pause_game", KEY_ESCAPE)


func _add_key_binding(action: StringName, physical_keycode: Key) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)

	var event := InputEventKey.new()
	event.physical_keycode = physical_keycode

	for existing_event in InputMap.action_get_events(action):
		if existing_event is InputEventKey and existing_event.physical_keycode == physical_keycode:
			return

	InputMap.action_add_event(action, event)
