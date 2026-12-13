extends Node2D

@onready var obstacle : PackedScene = preload("res://scenes/obstacle.tscn")
@onready var timer : Timer = $Timer
@onready var game_message : Label = $CanvasLayer/GameMessage

var game_started : bool = false
var game_over : bool = false

func _ready() -> void:
	timer.stop()
	
	# Load your custom gothic/vampire font
	var vampire_font = load("res://assets/Vampire.ttf")
	if vampire_font:
		game_message.add_theme_font_override("font", vampire_font)
	
		# Ghostly gray text with a dark-purple border
	game_message.add_theme_font_size_override("font_size", 60)
	game_message.add_theme_color_override("font_color", Color("#94a3b8")) # Ghostly silver-gray fill
	game_message.add_theme_color_override("font_outline_color", Color("#581c87")) # Dark purple border
	game_message.add_theme_constant_override("outline_size", 16)
	game_message.add_theme_color_override("font_shadow_color", Color("#090d16")) # Deep shadow for extra pop
	game_message.add_theme_constant_override("shadow_offset_x", 3)
	game_message.add_theme_constant_override("shadow_offset_y", 5)

	
	game_message.text = "ENTER THE NIGHT\nPRESS SPACE TO FLY"
	game_message.show()

func _process(_delta: float) -> void:
	if not game_started and Input.is_action_just_pressed("jump"):
		start_game()
		
	if game_over and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()

func start_game() -> void:
	game_started = true
	timer.start()
	game_message.hide()

func _on_timer_timeout() -> void:
	if game_over:
		return
		
	var obstacleInstance = obstacle.instantiate()
	obstacleInstance.position.x = 1152
	obstacleInstance.position.y = randi_range(100, 550)
	add_child(obstacleInstance)

func show_game_over() -> void:
	game_over = true
	timer.stop()
	game_message.text = "CLAIMED BY THE SHADOWS\nPRESS SPACE TO RISE AGAIN"
	game_message.show()
