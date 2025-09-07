extends Area2D

var value: int = 0
var dragging := false
var offset := Vector2.ZERO
var start_position := Vector2.ZERO
@onready var label: Label = $Label

func set_value(v: int) -> void:
	value = v
	if label:
		label.text = str(v)

func set_start_position(p: Vector2) -> void:
	start_position = p

func get_value() -> int:
	return value

func _ready() -> void:
	add_to_group("incorrect_keys")
	input_pickable = true
	monitoring = true
	monitorable = true
	set_collision_layer_value(1, true)
	set_collision_mask_value(1, true)

	if start_position == Vector2.ZERO:
		start_position = global_position

	# Asignar valor aleatorio para que nunca coincida con el MCM
	var fake_value = randi_range(1, 100)
	set_value(fake_value)

func _input_event(viewport, event, shape_idx) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			offset = global_position - get_global_mouse_position()
		else:
			dragging = false
			# Como es incorrecta, siempre regresa a su lugar
			global_position = start_position

func _process(_delta: float) -> void:
	if dragging:
		global_position = get_global_mouse_position() + offset
