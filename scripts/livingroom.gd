extends Node2D

@onready var get_keys = $GetKeys

func _ready():
	if(GameState.has_flag("GOT_KEYS")):
		get_keys.queue_free()

func _on_to_corridor_activated(hotspot):
	SceneManager.go_to("corridor")

func _on_get_keys_activated(hotspot):
	GameState.inventory.push_back("keys")
	GameState.set_flag("GOT_KEYS")
	UiManager.set_text("got some keys")
	hotspot.queue_free()
