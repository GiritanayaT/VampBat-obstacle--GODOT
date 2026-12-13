extends Node2D

var speed : float = 250

func _physics_process(delta: float) -> void:
	if get_node("/root/Main").game_over or not get_node("/root/Main").game_started:
		return
	position.x -= speed * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var main_node = get_node("/root/Main")
		if not main_node.game_over:
			# Tell the main script to handle showing the text layout on screen
			main_node.show_game_over()
