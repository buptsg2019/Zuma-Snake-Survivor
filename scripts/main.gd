extends Node
## 主场景：标题/入口，点击按钮进入游戏（后续接 game_world）

func _ready() -> void:
	var btn := get_node_or_null("StartButton") as Button
	if btn:
		btn.pressed.connect(_on_start_pressed)

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game/game_world.tscn")
