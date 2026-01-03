extends CharacterBody2D
@export var interactable = false
@export var speed = 400 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
func messagebox(message):
	$pladia.text = message
	$pladia.visible = true
func _ready():
	screen_size = get_viewport_rect().size
func get_input():
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * speed
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
func _physics_process(delta):
	get_input()
	move_and_collide(velocity * delta)
func _process(delta):
	#if Input.is_action_pressed("interact"):
	#	if !interactable:
	#		messagebox("That won't work")
	#	else:
	#		$pladia.visible = true
	if Input.is_action_pressed("move_down"):
		$AnimatedSprite2D.animation = "down"
	if Input.is_action_pressed("move_up"):
		$AnimatedSprite2D.animation = "up"
#
	if velocity.length() > 0:
		$pladia.visible = false
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.scale = Vector2(0.5,0.5)
		$AnimatedSprite2D.flip_v = false
	# See the note below about the following boolean assignment.
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.scale = Vector2(0.3,0.3)
		if velocity.y > 0:
			$AnimatedSprite2D.scale = Vector2(1,1)
#func _on_body_entered(_body):
#	hide() # Player disappears after being hit
#	velocity = Vector2(-1,-1)
	# Must be deferred as we can't change physics properties on a physics callback.
#	$CollisionShape2D.set_deferred("disabled", true)
