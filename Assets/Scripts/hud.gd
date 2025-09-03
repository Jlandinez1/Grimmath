extends CanvasLayer

@onready var contador_monedas: Label = $Contador_Monedas

func _ready() -> void:
	GameManager.coins_actualizada.connect(_on_coins_actualizada)
	_on_coins_actualizada(GameManager.coins)  # actualizar al iniciar

func _on_coins_actualizada(coins_actual:int) -> void:
	contador_monedas.text = str(coins_actual)
