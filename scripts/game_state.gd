extends Node

var inventory: Array[String]
var flags := {}

func set_flag(name: String, value := true):
	flags[name] = value

func has_flag(name: String) -> bool:
	return flags.get(name, false)
