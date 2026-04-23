extends CharacterBody2D

enum State { IDLE, FLEE, ESCAPED }

@export var speed := 160
@export var panic_distance := 180

var state = State.IDLE
var dog
var game_manager

func _ready():
	dog = get_tree().get_first_node_in_group("dog")
	game_manager = get_tree().get_first_node_in_group("manager")

func _physics_process(delta):
	if state == State.ESCAPED:
		return

	var dist = global_position.distance_to(dog.global_position)

	match state:
		State.IDLE:
			if dist < panic_distance:
				state = State.FLEE
				$AudioStreamPlayer2D.play()

		State.FLEE:
			var dir = (global_position - dog.global_position).normalized()
			velocity = dir * speed
			move_and_slide()
			
func escape():
	if state != State.ESCAPED:
		state = State.ESCAPED
		velocity = Vector2.ZERO
		game_manager.goose_escaped(self)
		queue_free()
