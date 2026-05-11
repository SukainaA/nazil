extends PathFollow2D

@export var speed := 100.0
@export var auto_start := true

var moving := false

func _ready():
	pass

func _process(delta):
	if progress_ratio >= 1.0:
		moving = false
		return
	
	if not moving:
		return
	
	progress += speed * delta
