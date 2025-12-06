extends Node

var world: Node2D = null
var current_location: Node2D

func _ready():
	world = get_tree().get_current_scene().get_node("World")
	go_to("bedroom")

func go_to(scene: String):
	if current_location:
		current_location.queue_free()
	var scene_path = "res://scenes/locations/"+scene+".tscn"
	var location = load(scene_path).instantiate()
	world.add_child(location)
	current_location = location
