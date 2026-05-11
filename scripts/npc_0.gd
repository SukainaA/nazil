extends Area2D

@export var id:int
var game

func _ready():
	game = get_parent().get_parent()

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		game.select_npc(id)
