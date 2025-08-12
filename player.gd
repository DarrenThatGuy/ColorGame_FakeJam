class_name Player extends CharacterBody2D

const SPEED = 300.0
const MAX_SPEED = 600.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_editing = false
var is_dead = false
var slip_speed = 0
var current_plat : String

func _input(event):
	if Input.is_action_just_pressed("Edit Mode"):
		is_editing = !is_editing
	
func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("Left", "Right")
	if direction and is_editing == false and is_dead == false:
			velocity.x = direction * SPEED
	
	move_and_slide()
	
func detect_platform(plat : Platform):
	current_plat = str(plat.property)
	var property = plat.platform_property.keys()[plat.property]
	if property == "NORMAL":
		pass
	elif property == "BOUNCY":
		velocity.y -= plat.bounce_power
	elif property == "DAMAGE":
		print("Player Dead")
		is_dead = true
	else:
		print("Platform has no property, or error")


func _on_platform_detection_body_entered(body):
	if body is StaticBody2D:
		detect_platform(body)
		print(body.platform_property.keys()[body.property])
