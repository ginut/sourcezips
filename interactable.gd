extends Sprite2D
var triggerable = false
var player
func _input(event):
	if Input.is_action_just_pressed("interact"):
		if triggerable:
			player.messagebox("test")
func _on_area_2d_area_entered(body):
	#print("enter")
	player = body.get_parent()
	triggerable = true



func _on_area_2d_area_exited(body):
	triggerable = true
