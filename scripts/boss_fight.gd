extends Node2D

@onready var red_light: Sprite2D = $red_light
@onready var yellow_light: Sprite2D = $yellow_light
@onready var green_light: Sprite2D = $green_light
@onready var idle_animation: AnimatedSprite2D = $idle_animation
@onready var fight_animation: AnimatedSprite2D = $fight_animation


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("red"):
			if red_light.enabled:
				red_light.enabled= false
				
			elif !red_light.enabled:
				red_light.enabled= true
#this is referenced in the throwables script to play animations 		
func animation(animation_name: String):
	idle_animation.visible = false
	fight_animation.visible = false
	get_node(animation_name).visible = true
