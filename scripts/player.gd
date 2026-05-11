extends CharacterBody2D

var z = 0.0
var z_velocity = 0.0
var gravity = 1200
var jump_force = 400
var is_jumping = false
var shrinked = false
var anger_max_value = 5
var anger_value = 0
var collected_chai = 0
var moving = false
var auto_moving = true
var current_lane = 1


@onready var ui: Control = $"../CanvasLayer/ui"
@onready var camera_2d: Camera2D = $Camera2D
@onready var car_animation: AnimatedSprite2D = $Animation
@onready var tea_collect: AnimatedSprite2D = $tea_collect
@onready var tea_audio: AudioStreamPlayer2D = $tea_audio

func _ready() -> void:
	car_animation.play("Idle")
	await get_tree().create_timer(2.0).timeout
	moving = true


func _physics_process(delta):
	# start moving
	#if Input.is_action_just_pressed("ui_accept") and auto_moving:
		#moving = true
		#ui.space_to_start()

	# lane switching
	if Input.is_action_just_pressed("ui_right") :
		if current_lane < 2:
			current_lane += 1
			
			position.x += 200
			position.y -= 100


	elif Input.is_action_just_pressed("ui_left") :
		if current_lane > 0:
			current_lane -= 1
			
			position.x -= 200
			position.y += 100

	# animation
	if velocity.length() > 0:
		if car_animation.animation != "driving":
			car_animation.play("driving")
	else:
		if car_animation.animation != "Idle":
			car_animation.play("Idle")

	# movement
	var speed = 550.0
	if auto_moving:
		if moving:
			velocity = Vector2(-speed, -speed * 0.5)
	else:
		var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = Vector2(input.y * speed, (input.y * speed) * 0.5)

	# jump
	if Input.is_action_just_pressed("ui_accept") and not is_jumping:
		z_velocity = jump_force
		is_jumping = true

	if is_jumping:
		z_velocity -= gravity * delta
		z += z_velocity * delta
		if z <= 0:
			z = 0
			z_velocity = 0
			is_jumping = false

	car_animation.position.y = -z
	$CollisionShape2D.position.y = -z

	# shrink
	if Input.is_action_just_pressed("shrink"):
		shrinked = !shrinked
		var tween = get_tree().create_tween()
		if shrinked:
			tween.tween_property(self, "scale", Vector2(0.5, 0.5), 0.2)
		else:
			tween.tween_property(self, "scale", Vector2(1, 1), 0.2)

	var prev_pos = position
	move_and_slide()
	if get_slide_collision_count() > 0:
		position.x = prev_pos.x

func tea_collect_animation():
	tea_collect.visible = true
	tea_collect.play("tea_play")
	tea_audio.play()
	await get_tree().create_timer(3.0).timeout
	tea_collect.visible = false
	tea_audio.stop()

func got_hit(body: Area2D):
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.INDIAN_RED, 0.05)
	tween.tween_interval(0.05)
	tween.tween_property(self, "modulate", Color.WHITE, 0.05)
	tween.tween_interval(0.05)
	tween.tween_property(self, "modulate", Color.INDIAN_RED, 0.05)
	tween.tween_interval(0.05)
	tween.tween_property(self, "modulate", Color.WHITE, 0.05)
	anger_value += 1

func collect_chai():
	tea_collect_animation()
	collected_chai += 1
	if anger_value > 0:
		anger_value -= 1
