extends Node2D

@onready var background = $Background

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func set_background(texture_path: String):
	background.texture = load(texture_path)
