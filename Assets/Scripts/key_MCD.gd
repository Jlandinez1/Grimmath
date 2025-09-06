extends Area2D 

var value:int = 0 
var dragging := false 
var offset := Vector2.ZERO 
var start_position := Vector2.ZERO 
@onready var label: Label = $Label 

func set_value(v:int) -> void: 
	value = v 
	if label: 
		label.text = str(v) 
	
func set_start_position(p:Vector2) -> void: 
	start_position = p 
	pass
		
func get_value() -> int: 
	return value 
	
func _ready() -> void: 
	input_pickable = true 
	monitoring = true 
	monitorable = true 
	set_collision_layer_value(1, true) 
	set_collision_mask_value(1, true) 
	if start_position == Vector2.ZERO: 
		start_position = global_position 
		
func _input_event(viewport, event, shape_idx) -> void: 
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT: 
		if event.pressed: 
			dragging = true 
			offset = global_position - get_global_mouse_position() 
		else: 
			dragging = false 
			var opened := false 
			for area in get_overlapping_areas(): 
				if area.is_in_group("locks") and area.has_method("check_key"): 
					if area.check_key(self): 
						opened = true 
						if not opened: 
							global_position = start_position 
							
func _process(_delta: float) -> void: 
	if dragging: global_position = get_global_mouse_position() + offset
