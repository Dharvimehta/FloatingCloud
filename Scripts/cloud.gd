extends RigidBody2D

@onready var killzone: Area2D = $killzone
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_alive = true
var started=false

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("fly") && is_alive:
		if !started:
			start_game()
		fly()
			
func start_game():
	started= true
	gravity_scale=0.7
	
func fly():
	linear_velocity.y= -340.0
	animation_player.play("fly")
	
	
