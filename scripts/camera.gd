extends Camera3D

@export var raycast:RayCast3D
@export var animation_camera:AnimationPlayer
@export var camera:Camera3D
@onready var start_camera_pos := Vector3(5.373, 1.607, 3.372)
@onready var start_camera_rotation := Vector3(24.8, 0, 0)


var turned = false
var can_be_turned = true
var at_the_trolly = false


func _ready() -> void:
	camera.rotation = start_camera_rotation
	camera.position = start_camera_pos


func _process(_delta: float) -> void:
	var mouse_pos := get_viewport().get_mouse_position()
	var screen_size := get_viewport().get_visible_rect().size 
	var world_pos := project_position(mouse_pos, 30)
	
	
	if Globalbus.camera_turned == true and Input.is_action_just_pressed("leftclick") and Globalbus.trolly_hovering == true and at_the_trolly == false:
		animation_camera.queue("trolly")
		at_the_trolly = true
		Globalbus.at_the_trolly2 = true
		


	if can_be_turned == true and mouse_pos >= Vector2(screen_size) and at_the_trolly == false: 
		Globalbus.camera_turned = true
		turned = true
		can_be_turned = false
		animation_camera.queue("turn around")
	if turned == true and mouse_pos <= Vector2(0, 0) and at_the_trolly == false:
		Globalbus.camera_turned = false
		turned = false
		can_be_turned = true
		animation_camera.play_backwards("turn around")
	if mouse_pos <= Vector2(0, 0) and at_the_trolly == true:
		animation_camera.queue("back_from_trolly")
		turned = false
		can_be_turned = true
		at_the_trolly = false
		Globalbus.camera_turned = false
		Globalbus.at_the_trolly2 = false

		
		
		
