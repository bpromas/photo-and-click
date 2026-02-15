extends Node2D

func _on_to_bedroom_activated(hotspot):
	SceneManager.go_to("bedroom")

func _on_to_living_room_activated(hotspot):
	SceneManager.go_to("livingroom")

func _on_to_big_door_activated(hotspot):
	SceneManager.go_to("bigdoor")
