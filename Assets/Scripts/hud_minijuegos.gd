extends CanvasLayer

@onready var heart_1: AnimatedSprite2D = $HBoxContainer/TextureRect/Heart1
@onready var heart_2: AnimatedSprite2D = $HBoxContainer/TextureRect2/Heart2
@onready var heart_3: AnimatedSprite2D = $HBoxContainer/TextureRect3/Heart3

var heart_list : Array[TextureRect]
var health = 3

func _ready() -> void:
	var heart_parent = $HBoxContainer
	for child in heart_parent.get_children():
		heart_list.append(child)
	print(heart_list)
	
func take_damage():
	if health > 0:
		health -= 1
		update_heart_display()
		
func update_heart_display():
	if health == 2:
		heart_3.play("lose")
	elif health == 1:
		heart_2.play("lose")
	elif health == 0:
		heart_1.play("lose")
