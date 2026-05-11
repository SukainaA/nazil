extends PathFollow2D

@export var speed :=500.0
@export var auto_start : bool

var moving := false

func _ready():
	moving = auto_start

func _process(delta):
	
	if progress_ratio >= 1.0:
		moving = false
		queue_free()
		return
	
	
	if not moving:
		return
	
	progress += speed * delta
