extends Area2D

var dragging = false
var drag_offset = Vector2.ZERO
var original_position: Vector2
var snapped_to: Node = null
@onready var person_abaya: Area2D = $"."

func _ready():
	original_position = global_position
	input_pickable = true

func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			
			if snapped_to:
				snapped_to.is_occupied = false
				snapped_to = null
			dragging = true
			drag_offset = global_position - get_global_mouse_position()
			z_index = 10
		else:
			dragging = false
			z_index = 0
			_try_snap()

func _process(_delta):
	if dragging:
		global_position = get_global_mouse_position() + drag_offset


#func _try_snap():
	#for area in get_overlapping_areas():
		#if area.is_in_group("seat") and area.correct_person == name and not area.is_occupied:
			#global_position = area.global_position
			#area.is_occupied = true
			#snapped_to = area
			#get_parent().passenger_seated()
			#$seated.visible = true
			#$standing_up.visible = false
		#
			#return
	## Wrong seat or no seat — go back
	#global_position = original_position
func _try_snap():
	for area in get_overlapping_areas():
		if area.is_in_group("seat") and area.correct_person == name and not area.is_occupied:
			global_position = area.global_position
			area.is_occupied = true
			snapped_to = area
			z_index = area.z_index  # inherit the seat's z_index
			get_parent().passenger_seated()
			$seated.visible = true
			$standing_up.visible = false
			$CollisionShape2D.disabled = true
			return
	global_position = original_position
