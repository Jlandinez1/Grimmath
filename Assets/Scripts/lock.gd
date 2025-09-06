extends Area2D

@onready var label1: Label = $Label
@onready var label2: Label = $Label2
@onready var incorrect_key: Area2D = $"../Incorrect_Key"
@onready var incorrect_key_2: Area2D = $"../Incorrect_Key2"
@onready var min: Label = $"../Min"
@onready var next_level: Timer = $"../NextLevel"

var num1:int = 0
var num2:int = 0
var correct_mcm:int = 0

func _ready() -> void:
	add_to_group("locks")
	monitoring = true
	monitorable = true

func set_numbers(a:int, b:int) -> void:
	num1 = a
	num2 = b
	label1.text = str(a)
	label2.text = str(b)
	correct_mcm = mcm(a, b)

func check_key(key:Area2D) -> bool:
	print("🔑 Recibí una llave:", key.name)
	if key.has_method("get_value") and key.get_value() == correct_mcm:
		min.text = "✅ ¡Ganaste! El candado se abrió con el MCM"
		GameManager.add_score()
		next_level.start()
		queue_free()
		return true
	min.text = "❌ Llave incorrecta"
	return false

func mcm(a:int, b:int) -> int:
	return int((a * b) / mcd(a, b))

func mcd(a:int, b:int) -> int:
	while b != 0:
		var t := b
		b = a % b
		a = t
	return a
