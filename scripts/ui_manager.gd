extends Node

var ui: Control
var textbox: Label
var timer: Timer

func _ready():
	ui = get_tree().get_current_scene().get_node("UI")
	textbox = ui.get_node("TextBox")
	timer = ui.get_node("Timer")

	timer.timeout.connect(_on_timer_timeout)

func set_text(string: String):
	textbox.text = string
	timer.start()

func _on_timer_timeout():
	textbox.text = ""
