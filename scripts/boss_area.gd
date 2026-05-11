extends Area2D
@onready var throwables: Node2D = $"../throwables"
@onready var memory_game: Control = $"../CanvasLayer/memory_game"
@onready var boss_theme: AudioStreamPlayer = $"../boss_theme"
@onready var main_game_theme: AudioStreamPlayer = $"../main_game_theme"







# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		
		body.auto_moving = false
		body.moving = false
		main_game_theme.stop()
		boss_theme.play()
		memory_game.visible = true
		throwables.start_boss_fight()
		var tween = get_tree().create_tween()
		tween.tween_property(body.camera_2d, "zoom", Vector2(0.5, 0.5), 0.2)
		tween.tween_property(body.camera_2d, "position", Vector2(-160, -500), 0.2)
		tween.tween_property(memory_game, "position", Vector2(0,0), 0.4)
		queue_free()
