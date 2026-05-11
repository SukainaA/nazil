extends Node2D
@onready var main_game_theme: AudioStreamPlayer = $main_game_theme


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_game_theme.play()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
