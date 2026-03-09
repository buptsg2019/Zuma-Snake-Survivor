extends Node2D
## 蛇：蛇头朝向与持续移动，蛇身由祖玛球组成。见 docs/tech/class_snake.md

signal died(reason: int) ## DeathReason

const TRAJECTORY_MAX_POINTS := 512
const MIN_BALL_COUNT := 2

@export var speed: float = 120.0
@export var speed_paralyzed: float = 40.0

var move_direction: Vector2 = Vector2.UP
var is_paralyzed: bool = false
var trajectory: PackedVector2Array = PackedVector2Array()
var body_balls: Array = [] ## 蛇身祖玛球数据 [{color, type}, ...] 或节点引用

@onready var head: CharacterBody2D = $Head
@onready var body_container: Node2D = $BodyContainer

func _ready() -> void:
	if head:
		head.position = position
	_trajectory_append(head.global_position if head else global_position)

func _physics_process(delta: float) -> void:
	var current_speed := speed_paralyzed if is_paralyzed else speed
	if head:
		head.velocity = move_direction.normalized() * current_speed
		head.move_and_slide()
		_trajectory_append(head.global_position)
	_update_body_positions()
	_check_death()

func set_direction(direction: Vector2) -> void:
	if is_paralyzed or direction.is_zero_approx():
		return
	move_direction = direction.normalized()

func _trajectory_append(pos: Vector2) -> void:
	trajectory.append(pos)
	if trajectory.size() > TRAJECTORY_MAX_POINTS:
		trajectory.remove_at(0)

func _update_body_positions() -> void:
	# 框架：身体段沿 trajectory 插值，具体由 BodyContainer 内子节点或生成逻辑实现
	if not body_container:
		return
	var n := body_container.get_child_count()
	var step := 1.0
	if n > 0 and trajectory.size() > n:
		step = float(trajectory.size() - 1) / float(n)
	for i in range(n):
		var node = body_container.get_child(i)
		var t := (i + 1) * step
		var idx := int(t)
		if idx >= trajectory.size() - 1:
			idx = trajectory.size() - 2
		if idx >= 0 and idx < trajectory.size() - 1:
			var a := trajectory[idx]
			var b := trajectory[idx + 1]
			node.global_position = a.lerp(b, t - idx)

func get_ball_at_index(i: int):
	if i < 0 or i >= body_balls.size():
		return null
	return body_balls[i]

func insert_ball_at(index: int, ball_data: Dictionary) -> void:
	# 远程敌命中时插入一颗球。框架：仅改数据，表现可后续同步
	body_balls.insert(index, ball_data)
	# TODO: 在 BodyContainer 对应位置生成 ZumaBall 实例并插入

func remove_balls_in_range(from_index: int, to_index: int) -> void:
	# 消除逻辑调用。框架：仅改数据
	for i in range(to_index, from_index - 1, -1):
		if i >= 0 and i < body_balls.size():
			body_balls.remove_at(i)
	# TODO: 同步移除/更新 BodyContainer 内节点

func _check_death() -> void:
	if body_balls.size() < MIN_BALL_COUNT:
		die(2) # DeathReason.BALL_COUNT_LESS_THAN_TWO
	# TODO: 蛇头与身体段碰撞检测 -> die(0)
	# TODO: 身体被完全消除 -> die(1)

func die(reason: int) -> void:
	died.emit(reason)
	# GameWorld 监听 died 做结算
	set_physics_process(false)
