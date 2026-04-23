extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scene = load("res://goose.tscn")
	for i in 5:
		var goose = scene.instantiate()
		goose.name = 'Goose' + str(i)
		goose.position = Vector2(400 + i*25, 350 - i*20) # Set position before adding to tree
		add_child(goose)
	$UI/HBox/EndScreen.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
