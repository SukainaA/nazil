extends Node2D
@onready var player: CharacterBody2D = $"../Player"

@onready var first_can: PathFollow2D = $first_can/PathFollow2D
@onready var first_can2: PathFollow2D = $first_can2/PathFollow2D
@onready var first_can3: PathFollow2D = $first_can3/PathFollow2D
@onready var first_can4: PathFollow2D = $first_can4/PathFollow2D
@onready var first_can5: PathFollow2D = $first_can5/PathFollow2D
@onready var first_can6: PathFollow2D = $first_can6/PathFollow2D

@onready var second_can: PathFollow2D = $second_can/PathFollow2D
@onready var second_can2: PathFollow2D = $second_can2/PathFollow2D
@onready var second_can3: PathFollow2D = $second_can3/PathFollow2D
@onready var second_can4: PathFollow2D = $second_can4/PathFollow2D
@onready var second_can5: PathFollow2D = $second_can5/PathFollow2D
@onready var second_can6: PathFollow2D = $second_can6/PathFollow2D

@onready var third_can: PathFollow2D = $third_can/PathFollow2D
@onready var third_can2: PathFollow2D = $third_can2/PathFollow2D
@onready var third_can3: PathFollow2D = $third_can3/PathFollow2D
@onready var third_can4: PathFollow2D = $third_can4/PathFollow2D
@onready var third_can5: PathFollow2D = $third_can5/PathFollow2D
@onready var third_can6: PathFollow2D = $third_can6/PathFollow2D

@onready var boss_fight: Node2D = $"../boss_fight"
var first_wave_done = false
@onready var memory_game: Control = $"../CanvasLayer/memory_game"
var red_count =0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
	
func start_boss_fight():
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 2
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)
	timer.start()
	
#boss fight code
func _on_timer_timeout():
	first_wave()
	await get_tree().create_timer(10.0).timeout # Waits for 2 seconds
	first_memory_game()


#first wave of throwables (gas cylinders)
func first_wave():
	boss_fight.animation("fight_animation")
	first_can.moving = true
	await get_tree().create_timer(1.5).timeout
	second_can.moving = true
	await get_tree().create_timer(1.5).timeout 
	third_can.moving = true
	await get_tree().create_timer(1.5).timeout 
	first_can2.moving = true
	await get_tree().create_timer(1.5).timeout 
	second_can2.moving = true
	await get_tree().create_timer(1.5).timeout 
	third_can2.moving = true

func second_wave():
	boss_fight.animation("fight_animation")
	first_can3.moving = true
	await get_tree().create_timer(1).timeout 
	second_can3.moving = true
	await get_tree().create_timer(1).timeout 
	third_can3.moving = true
	await get_tree().create_timer(1).timeout 
	first_can4.moving = true
	await get_tree().create_timer(1).timeout 
	second_can4.moving = true
	await get_tree().create_timer(1).timeout 
	third_can4.moving = true
	await get_tree().create_timer(4).timeout 
	second_memory_game()


func third_wave():
	boss_fight.animation("fight_animation")
	first_can5.moving = true
	await get_tree().create_timer(0.6).timeout 
	second_can5.moving = true
	await get_tree().create_timer(0.6).timeout 
	third_can5.moving = true
	await get_tree().create_timer(0.6).timeout 
	first_can6.moving = true
	await get_tree().create_timer(0.6).timeout 
	second_can6.moving = true
	await get_tree().create_timer(0.6).timeout 
	third_can6.moving = true
	await get_tree().create_timer(4).timeout 
	third_memory_game()



	# red red green
func first_memory_game():
	boss_fight.animation("idle_animation")
	memory_game.show_memory_guide()
	await get_tree().create_timer(3.0).timeout 
	boss_fight.red_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.red_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.red_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.red_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = true
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = false 
	enable_buttons()
	memory_game.show_memory_guide2()
	var seq: Array[String] = ["red", "red", "green"]
	memory_game.set_sequence(seq)
	memory_game.answer_correct.connect(first_correct)
	memory_game.answer_wrong.connect(first_wrong)
	
	# yellow red red green
func second_memory_game():
	boss_fight.animation("idle_animation")
	memory_game.show_memory_guide()
	await get_tree().create_timer(3.0).timeout 
	boss_fight.yellow_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.yellow_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.red_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.red_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.red_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.red_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = true
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = false 
	enable_buttons()
	memory_game.show_memory_guide2()
	
	var seq2: Array[String] = ["yellow", "red", "red", "green"]
	memory_game.set_sequence(seq2)
	memory_game.answer_correct.connect(second_correct)
	memory_game.answer_wrong.connect(second_wrong)
	
	
	#yellow green green red 
func third_memory_game():
	boss_fight.animation("idle_animation")
	memory_game.show_memory_guide()
	await get_tree().create_timer(3.0).timeout 
	boss_fight.yellow_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.yellow_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.green_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.green_light.visible = true
	await get_tree().create_timer(1.0).timeout 
	boss_fight.green_light.visible = false
	await get_tree().create_timer(1.0).timeout
	boss_fight.red_light.visible = true
	await get_tree().create_timer(1.0).timeout
	boss_fight.red_light.visible = false 
	enable_buttons()
	memory_game.show_memory_guide2()
	var seq3: Array[String] = ["yellow", "green", "green", "red"]
	memory_game.set_sequence(seq3)
	memory_game.answer_correct.connect(third_correct)
	memory_game.answer_wrong.connect(third_wrong)
	
	
func enable_buttons():
	memory_game.red.disabled = false
	memory_game.yellow.disabled = false
	memory_game.green.disabled = false
	
func disable_buttons():
	memory_game.red.disabled = true
	memory_game.yellow.disabled = true
	memory_game.green.disabled = true
	
func first_correct():
	print("correct")
	memory_game.take_hit()
	memory_game.answer_wrong.disconnect(first_wrong)
	memory_game.answer_correct.disconnect(first_correct)
	
	disable_buttons()
	second_wave()
	
func first_wrong():
	print("wrong")
	player.anger_value+=1
	memory_game.answer_wrong.disconnect(first_wrong)
	memory_game.answer_correct.disconnect(first_correct)
	disable_buttons()
	second_wave()
	
func second_correct():
	print("correct")
	memory_game.take_hit()
	memory_game.answer_wrong.disconnect(second_wrong)
	memory_game.answer_correct.disconnect(second_correct)
	disable_buttons()
	third_wave()
	
func second_wrong():
	print("wrong")
	player.anger_value+=1
	
	memory_game.answer_wrong.disconnect(second_wrong)
	memory_game.answer_correct.disconnect(second_correct)
	disable_buttons()
	third_wave()
	
	
func third_correct():
	print("correct")
	memory_game.take_hit()
	memory_game.answer_wrong.disconnect(third_wrong)
	memory_game.answer_correct.disconnect(third_correct)
	disable_buttons()

	
func third_wrong():
	print("wrong")
	player.anger_value+=1

	
	
	memory_game.answer_wrong.disconnect(third_wrong)
	memory_game.answer_correct.disconnect(third_correct)
	disable_buttons()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
