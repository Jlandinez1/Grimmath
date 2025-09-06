extends Area2D

@onready var label1: Label = $Label
@onready var label2: Label = $Label2
@onready var incorrect_key_mcd: Area2D = $"../Incorrect_KeyMCD"
@onready var incorrect_key_mcd_2: Area2D = $"../Incorrect_KeyMCD2"
@onready var max: Label = $"../Max"
@onready var end: Timer = $"../../Ending/End"
@onready var score: Timer = $"../../Ending/Score"

var num1:int = 0
var num2:int = 0
var correct_mcd:int = 0

func _ready() -> void:
	add_to_group("locks")
	monitoring = true
	monitorable = true

func set_numbers(a:int, b:int) -> void:
	num1 = a
	num2 = b
	label1.text = str(a)
	label2.text = str(b)
	correct_mcd = mcd(a, b)

func check_key(key:Area2D) -> bool:
	print("🔑 Recibí una llave:", key.name)
	if key.has_method("get_value") and key.get_value() == correct_mcd:
		max.text = "✅ ¡Ganaste! El candado se abrió con el MCD"
		GameManager.add_score()
		score.start()
		end.start()
		queue_free()
		return true
	max.text = "❌ Llave incorrecta"
	return false

func mcd(a:int, b:int) -> int:
	while b != 0:
		var t := b
		b = a % b
		a = t
	return a
