extends Area2D

@export var person_passing: PathFollow2D
@export var taxi: PathFollow2D

func _ready() -> void:
	pass # Replace with function body.


				   
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		person_passing.moving = true
		taxi.moving = true
