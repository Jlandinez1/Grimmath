extends CanvasLayer

#Inicializamos los labels como variables ya que vamos a cambiar sus textos
@onready var contador_monedas: Label = $Contador_Monedas 
@onready var contador_score: Label = $Contador_Score

func _ready() -> void: 
#Conectamos las señales del GameManager
	GameManager.coins_actualizada.connect(_on_coins_actualizada) 
	GameManager.score_actualizado.connect(_on_score_actualizado)
#Llamamos las funciones para actualizar al iniciar
	_on_coins_actualizada(GameManager.coins)
	_on_score_actualizado(GameManager.score)

func _on_coins_actualizada(coins_actual:int) -> void:
	contador_monedas.text = str(coins_actual) #Actualizamos el texto de las monedas

func _on_score_actualizado(score_actual:int) -> void:
	contador_score.text = str(score_actual) #Actualizamos el texto del puntaje
