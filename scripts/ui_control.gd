#extends Control
#
#@onready var texture_progress_bar: TextureProgressBar = $TextureProgressBar
#@onready var anger_bar: TextureProgressBar = $anger_bar
#
#@export var player: CharacterBody2D
#@export var level_path: Path2D
#const ANGER_TEXTURES = {
	#"anger_1" : preload("res://sprites/anger_1.png"),
	#"anger_2" : preload("res://sprites/anger_2.png"),
	#"anger_3" : preload("res://sprites/anger_3.png")
	#
#}
#
#
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#texture_progress_bar.max_value = level_path.curve.get_baked_length()
	#anger_bar.max_value = player.anger_max_value
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#
	##finds the nearest point on the path to the car
	#if player and level_path:
		#var offset = level_path.curve.get_closest_offset(player.global_position)
		#if offset >= texture_progress_bar.value:
			#texture_progress_bar.value = offset
			#
	#if player.anger_value < 3 :
		#$anger_bar.texture_under = ANGER_TEXTURES["anger_1"]
		#$anger_bar.texture_progress = ANGER_TEXTURES["anger_1"]			
	#if player.anger_value == 3 :
		#$anger_bar.texture_under = ANGER_TEXTURES["anger_2"]
		#$anger_bar.texture_progress = ANGER_TEXTURES["anger_2"]	
	#if player.anger_value > 3 :
		#$anger_bar.texture_under = ANGER_TEXTURES["anger_3"]
		#$anger_bar.texture_progress = ANGER_TEXTURES["anger_3"]			
#
	#if player.anger_value <=anger_bar.max_value:
		#anger_bar.value = player.anger_value

extends Control

@onready var texture_progress_bar: TextureProgressBar = $TextureProgressBar
@onready var anger_bar: TextureProgressBar = $anger_bar
@onready var anim1: AnimatedSprite2D = $Anger_1
@onready var anim2: AnimatedSprite2D = $Anger_2
@onready var anim3: AnimatedSprite2D = $Anger_3
@onready var anger_bar_red: TextureProgressBar = $anger_bar_red
@export var player: CharacterBody2D
@export var level_path: Path2D
@onready var driving_guide: RichTextLabel = $driving_guide
@onready var driving_guide_2: RichTextLabel = $driving_guide2

func _ready() -> void:
	await get_tree().create_timer(4.0).timeout 
	driving_guide.visible = false
	texture_progress_bar.max_value = level_path.curve.get_baked_length()
	anger_bar.max_value = player.anger_max_value
	anger_bar_red.max_value = player.anger_max_value
	anger_bar_red.modulate = Color(1, 0, 0, 0.2)  
	anim1.play()
	anim2.play()
	anim3.play()

func space_to_start():
	driving_guide_2.visible = false

func _process(delta: float) -> void:
	if player and level_path:
		var offset = level_path.curve.get_closest_offset(player.global_position)
		if offset >= texture_progress_bar.value:
			texture_progress_bar.value = offset
			
			

		
	if player.anger_value < 3:
	
		anim1.visible = true
		anim2.visible = false
		anim3.visible = false
	elif player.anger_value == 3:
		anim1.visible = false
		anim2.visible = true
		anim3.visible = false
	elif player.anger_value > 3:
		anim1.visible = false
		anim2.visible = false
		anim3.visible = true

	if player.anger_value <= anger_bar.max_value:
		anger_bar.value = player.anger_value
		anger_bar_red.value = player.anger_value  # red layer matches
		
	if player.anger_value >= anger_bar.max_value:
		get_tree().change_scene_to_file("res://scenes/lose_screen.tscn")
