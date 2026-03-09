extends Node2D
## 游戏世界：地图、相机、蛇、敌人、小地图挂载。见 docs/tech/class_game_world.md

var snake: Node2D

@onready var world: Node2D = $World
@onready var camera: Camera2D = $Camera2D
@onready var ui: CanvasLayer = $UI

func _ready() -> void:
	_spawn_snake()
	_setup_camera()
	# 敌人、奖励生成与 Minimap 数据后续接入

func _spawn_snake() -> void:
	var snake_scene := preload("res://scenes/game/player/snake.tscn") as PackedScene
	snake = snake_scene.instantiate()
	snake.position = Vector2.ZERO
	# 初始至少 2 颗身体球，避免开局即触发「仅剩蛇头」死亡
	snake.body_balls = [{"color": 0, "type": 0}, {"color": 1, "type": 0}]
	if snake.has_signal("died"):
		snake.died.connect(_on_snake_died)
	if world:
		world.add_child(snake)

func _setup_camera() -> void:
	if camera and snake:
		var head = snake.get_node_or_null("Head")
		if head:
			camera.position_smoothing_enabled = true
			# 每帧在 _process 中让相机跟随蛇头，不旋转
		else:
			camera.global_position = snake.global_position

func _process(_delta: float) -> void:
	if camera and snake:
		var head = snake.get_node_or_null("Head")
		var target := snake.global_position
		if head:
			target = head.global_position
		camera.global_position = target
		camera.rotation = 0.0
	# 输入转发给蛇（蛇头始终朝上，只改世界中的方向）
	if snake and snake.has_method("set_direction"):
		var dir := Vector2(
			Input.get_axis("move_left", "move_right"),
			Input.get_axis("move_up", "move_down")
		)
		if not dir.is_zero_approx():
			snake.set_direction(dir)

func _on_snake_died(_reason: int) -> void:
	# TODO: 结算界面、返回主菜单或重开
	print("Snake died, reason: ", _reason)
