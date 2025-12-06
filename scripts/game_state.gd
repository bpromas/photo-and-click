extends Node

var inventory := []
var flags := {}  # Dictionary<String, bool>
var current_scene_id := "office_day"

func set_flag(name: String, value: bool):
	flags[name] = value

func has_flag(name: String) -> bool:
	return flags.get(name, false)

func add_item(item_id: String):
	if item_id not in inventory:
		inventory.append(item_id)
