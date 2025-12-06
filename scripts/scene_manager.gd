extends Node

var world: Node2D = null

func _ready():
	world = get_tree().get_current_scene().get_node("World")
	go_to("bedroom")

func go_to(scene_id: String):
	match scene_id:
		"bedroom":
			world.call_deferred("set_background", "res://images/bedroom.jpg")
			GameState.current_scene_id = "bedroom"
		"corridor":
			world.call_deferred("set_background", "res://images/corridor.jpg")
			GameState.current_scene_id = "corridor"
			
			
func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if GameState.current_scene_id == "bedroom":
			go_to("corridor")
		else:
			go_to("bedroom")
