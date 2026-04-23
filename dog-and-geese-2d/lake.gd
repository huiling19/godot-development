extends Area2D

func _ready():
	body_entered.connect(_on_lake_body_entered)

func _on_lake_body_entered(body):
	if body.name.begins_with("Goose"):
		#body.state = body.State.ESCAPED
		$AudioStreamPlayer2D.play()
		body.escape()
