extends CanvasLayer

var score_label
var timer_label
var end_screen
var result_text

func _ready():
	add_to_group("ui")
	
	var restart_button = $HBox/EndScreen/VBox/RestartButton
	restart_button.pressed.connect(_on_restart_button_pressed)

	score_label = $VBox/ScoreLabel
	timer_label = $VBox/TimerLabel
	end_screen = $HBox/EndScreen
	result_text = $HBox/EndScreen/VBox/ResultText

	end_screen.visible = false

func update_score(score):
	score_label.text = "Geese: " + str(score)
	
func update_timer(time):
	timer_label.text = "Time: " + str(int(time))

func show_win():
	end_screen.visible = true
	result_text.text = "Dog Win!"

func show_lose():
	end_screen.visible = true
	result_text.text = "Goose Win!"
	
func _on_restart_button_pressed():
	# Ensures the game unpauses if the button is pressed during a pause
	get_tree().paused = false 
	get_tree().change_scene_to_file("res://main.tscn")
