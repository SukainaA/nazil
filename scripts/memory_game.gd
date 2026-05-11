extends Control
@onready var red: Button = $red
@onready var yellow: Button = $yellow
@onready var green: Button = $green

@onready var memory_guide: RichTextLabel = $memory_guide

signal answer_correct
signal answer_wrong

@onready var boss_health: TextureProgressBar = $boss_health
@onready var memory_guide_2: RichTextLabel = $memory_guide2

var expected_sequence: Array[String] = []
var player_sequence: Array[String] = []

func _ready():
	
	boss_health.max_value = 3
	boss_health.value = 3
	$red.pressed.connect(_on_button.bind("red"))
	$green.pressed.connect(_on_button.bind("green"))
	$yellow.pressed.connect(_on_button.bind("yellow"))

func set_sequence(sequence: Array[String]):
	expected_sequence = sequence
	player_sequence = []

func _on_button(color: String):
	player_sequence.append(color)
	
	var i = player_sequence.size() - 1
	if player_sequence[i] != expected_sequence[i]:
		player_sequence = []
		emit_signal("answer_wrong")
		return
	
	if player_sequence.size() == expected_sequence.size():
		player_sequence = []
		emit_signal("answer_correct")


#boss health bar

func take_hit():
	boss_health.value -= 1
	if boss_health.value <= 0:
		print("boss dead!")
		get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
		
func show_memory_guide():
	memory_guide.visible = true
	await get_tree().create_timer(2.0).timeout
	memory_guide.visible = false 
	
func show_memory_guide2():
	memory_guide_2.visible = true
	await get_tree().create_timer(2.0).timeout
	memory_guide_2.visible = false 


func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/isometric_scene.tscn")
