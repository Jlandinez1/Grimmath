extends CanvasLayer

@onready var panel = $Panel
@onready var resume_button = $Panel/VBoxContainer/Resume
@onready var restart_button = $Panel/VBoxContainer/Restart
@onready var quit_button = $Panel/VBoxContainer/Quit

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # Sin esta linea el menu tambien queda en pausa y no funciona
	panel.visible = false #Al iniciar el juego el menu no es visible
	
	# Conectar botones
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _input(event: InputEvent) -> void:
	# Detecta la tecla Esc para pausar/reanudar
	if event.is_action_pressed("pausa"): # "La accion pausa la colocamos en el boton de esc
		_toggle_pause()

func _toggle_pause():
	if get_tree().paused: #Si la escena esta pausada
		get_tree().paused = false #Se despausa
		panel.visible = false #Esconde el panel
	else: #Si no esta pausada
		get_tree().paused = true #La pausa
		panel.visible = true #Muestra el panel

# Botones
func _on_resume_pressed() -> void: #Cuando se presiona el boton reanudar
	_toggle_pause() #Se quita la pausa

func _on_restart_pressed() -> void: #Cuando se presiona el boton de reiniciar
	get_tree().paused = false #Despausa la escena
	get_tree().reload_current_scene() #Recarga la escena

func _on_quit_pressed() -> void: #Cuando se presiona el boton de salir
	get_tree().paused = false #Despausa la escena
	get_tree().quit() #Se sale del juego
