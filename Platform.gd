class_name Platform extends StaticBody2D

enum platform_property {NORMAL, BOUNCY, DAMAGE}

@export var bounce_power : int
@export var slip_power : int
@export var starting_property : int

var property

# Called when the node enters the scene tree for the first time.
func _ready():
	property = starting_property
	if property == 0:
		$"../Platform2/CollisionShape2D".debug_color = Color.BLUE
	if property == 1:
		$"../Platform2/CollisionShape2D".debug_color = Color.PINK
	if property == 2:
		$"../Platform2/CollisionShape2D".debug_color = Color.CYAN

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
