extends CanvasLayer

@onready var panel = $Panel
@onready var resume_button = $Panel/VBoxContainer/Resume
@onready var restart_button = $Panel/VBoxContainer/Restart
@onready var quit_button = $Panel/VBoxContainer/Quit

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # Permite funcionar en pausa
	panel.visible = false
	
	# Conectar botones
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _input(event: InputEvent) -> void:
	# Detecta la tecla Esc para pausar/reanudar
	if event.is_action_pressed("pausa"): # "ui_cancel" suele ser ESC
		_toggle_pause()

func _toggle_pause():
	if get_tree().paused:
		get_tree().paused = false
		panel.visible = false
	else:
		get_tree().paused = true
		panel.visible = true

# Botones
func _on_resume_pressed() -> void:
	_toggle_pause()

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()
