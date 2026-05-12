extends Node3D

@export var animator : AnimationPlayer


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass
		

func _on_mouse_entered() -> void:
	if Globalbus.at_the_trolly2 == false:
		Globalbus.trolly_hovering = true
		animator.queue("bobble")
	



func _on_mouse_exited() -> void:
	if Globalbus.at_the_trolly2 == false:
		Globalbus.trolly_hovering = true
		animator.play_backwards("bobble")
