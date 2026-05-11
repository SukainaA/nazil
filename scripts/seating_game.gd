extends Node2D
@onready var girl_text_bubble: Sprite2D = $person_girl/text_bubble
@onready var abaya_text_bubble: Sprite2D = $person_abaya/text_bubble
@onready var alien_text_bubble: Sprite2D = $person_alien/text_bubble
@onready var arab_text_bubble: Sprite2D = $person_arab/text_bubble
@onready var guitar_text_bubble: Sprite2D = $person_guitar/text_bubble
@onready var hijab_text_bubble: Sprite2D = $person_hijab/text_bubble
var passengers_seated = 0
var total_passengers = 6
@onready var next_level_button: Button = $Button
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	audio_stream_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func passenger_seated():
	passengers_seated += 1
	if passengers_seated >= total_passengers:
		next_level_button.disabled = false
		
func _on_person_girl_mouse_entered() -> void:
	girl_text_bubble.visible = true


func _on_person_girl_mouse_exited() -> void:
	girl_text_bubble.visible = false


func _on_person_abaya_mouse_entered() -> void:
	abaya_text_bubble.visible = true


func _on_person_abaya_mouse_exited() -> void:
	abaya_text_bubble.visible = false


func _on_person_alien_mouse_entered() -> void:
	alien_text_bubble.visible = true


func _on_person_alien_mouse_exited() -> void:
	alien_text_bubble.visible = false


func _on_person_arab_mouse_entered() -> void:
	arab_text_bubble.visible = true


func _on_person_arab_mouse_exited() -> void:
	arab_text_bubble.visible = false


func _on_person_guitar_mouse_entered() -> void:
	guitar_text_bubble.visible = true


func _on_person_guitar_mouse_exited() -> void:
	guitar_text_bubble.visible = false


func _on_person_hijab_mouse_entered() -> void:
	hijab_text_bubble.visible = true

func _on_person_hijab_mouse_exited() -> void:
	hijab_text_bubble.visible = false


func _on_button_pressed() -> void:
	
	get_tree().change_scene_to_file("res://scenes/isometric_scene.tscn")
