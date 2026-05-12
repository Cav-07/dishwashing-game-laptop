class_name trolly_component
extends Node
# top_of_trolly = 0.471

@export var dish : Area3D
@export var get_bottom_of_dish : RayCast3D



@onready var firstsquarepos := Vector3(0.505, -0.136, -0.37)
@onready var secondsquarepos := Vector3(0.505, 0.014, -0.37)
@onready var thirdsquarepos := Vector3(0.505, 0.014, -0.16)
@onready var fourthsquarepos := Vector3(0.505, -0.136, -0.16)
@onready var fifthsquarepos := Vector3(0.505, -0.136, 0.088)
@onready var sixthsquarepos := Vector3(0.505, 0.014, 0.088)
@onready var seventhsquarepos := Vector3(0.505, 0.014, 0.319)
@onready var eigthsquarepos := Vector3(0.505, -0.136, 0.319)
@onready var rngdish := RandomNumberGenerator.new()


func _ready() -> void:
	get_bottom()
	var dishpos = rngdish.randi_range(1, 8)
	determine_pos(dishpos)
	var dishrot = rngdish.randf_range(1, 3)
	dish.rotation = Vector3(dishrot, 3.1156, 1.6078)
	
	print(dishpos)
	print(dishrot)
	print(bottom)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not Globalbus.at_the_trolly2:
		dish.hide()
	else:
		await get_tree().create_timer(0.5).timeout 
		dish.show()

func get_bottom():
	if get_bottom_of_dish.is_colliding():
		get_bottom_of_dish.get_collision_point()
		var bottom = get_bottom_of_dish.get_collision_point()
	
func determine_pos(dishpos):
	if dishpos == 1:
		dish.position = firstsquarepos
	elif dishpos == 2:
		dish.position = secondsquarepos
	elif dishpos == 3:
		dish.position = thirdsquarepos
	elif dishpos == 4:
		dish.position = fourthsquarepos
	elif dishpos == 5:
		dish.position = fifthsquarepos
	elif dishpos == 6:
		dish.position = sixthsquarepos
	elif dishpos == 7:
		dish.position = seventhsquarepos
	elif dishpos == 8:
		dish.position = seventhsquarepos
	return dishpos
