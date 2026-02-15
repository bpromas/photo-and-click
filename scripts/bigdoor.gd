extends Node2D

func _on_to_creepy_bedroom_activated(hotspot):
	if(GameState.has_flag("CREEPY_BEDROOM_UNLOCKED")):
		SceneManager.go_to("creepybedroom")
	elif(GameState.inventory.has("keys")):
		GameState.set_flag("CREEPY_BEDROOM_UNLOCKED")
		GameState.inventory.erase("keys")
		
		UiManager.set_text("I unlocked it. <lost item: keys>")
	else:
		UiManager.set_text("it's locked")

func _on_to_corridor_activated(hotspot):
	SceneManager.go_to("corridor")
