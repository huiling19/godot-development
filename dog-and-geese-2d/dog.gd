extends CharacterBody2D

var speed = 300

func _ready():
	add_to_group("dog")

func get_input():
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir.normalized() * speed

func _physics_process(_delta):
	get_input()
	#move_and_collide(velocity * _delta)
	move_and_slide()
