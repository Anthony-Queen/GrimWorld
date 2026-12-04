extends CharacterBody3D

class_name Player


@export var camera_3d : Camera3D
@export var animation_player : AnimationPlayer
@export var timer : Timer

# State machine
enum States {idle, walking}

var state : States = States.idle : set = set_state

const speed : float = 3.25 # Movement speed

var direction : Vector2

# Set battle's character
func _ready() -> void :
	
	get_parent().get_parent().player = self 


func _physics_process(_delta: float) -> void :
	
	# Get X and Z axis movement
	
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity.x = (direction.x * speed)
	
	velocity.z = (direction.y * speed)
	
	# Toggle between walking and running state
	if velocity.x == 0 and velocity.z == 0 :
		
		state = States.idle
	
	else :
		
		state = States.walking
	
	move_and_slide()


# Handle states and animations
func set_state(new_state : States) -> void :
	
	var _previous_state: States = state
	
	state = new_state
	
	if state == States.idle :
		
		animation_player.play("idle")
		
		if timer.paused == false :
			timer.paused = true
	
	if state == States.walking :
		
		animation_player.play("walking")
		
		if timer.paused == true :
			timer.paused = false
