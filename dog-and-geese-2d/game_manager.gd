extends Node

@export var total_geese := 5
@export var time_limit := 900

var score := 0
var time_left := 0

var ui

func _ready():
	add_to_group("manager")
	time_left = time_limit
	await get_tree().process_frame
	ui = get_tree().get_first_node_in_group("ui")
	ui.update_score(score)
	ui.update_timer(time_left)

func _process(delta):
	time_left -= delta
	ui.update_timer(time_left)

	if time_left <= 0:
		$AudioStreamPlayer2D.play()
		lose_game()

func goose_escaped(goose):
	score += 1
	ui.update_score(score)
	#if score >= total_geese:
	$AudioStreamPlayer2D.play()
	win_game()

func win_game():
	get_tree().paused = true
	ui.show_win()

func lose_game():
	get_tree().paused = true
	ui.show_lose()
	
