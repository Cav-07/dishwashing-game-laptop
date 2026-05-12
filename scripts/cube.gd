extends RigidBody3D


@export var rigidbody:RigidBody3D
var rotating = false



func _process(delta: float) -> void:
	pass

func _input(event):
	if Input.is_action_just_pressed("leftclick"):
		rotating = true
		
	if Input.is_action_just_released("leftclick"):
		rotating = false
	
	if event is InputEventMouseMotion and rotating:
		var delta = get_process_delta_time()
		var rel = event.relative
		
		constant_torque.x = rel.y * 50 * delta
		constant_torque.y = rel.x * 50 * delta
		constant_torque.z = rel.y * 50 * delta
		
		

	if event is InputEventMouseMotion and not rotating:
		var rel = event.relative
		var delta = get_process_delta_time()

















func _ready() -> void:
	pass
