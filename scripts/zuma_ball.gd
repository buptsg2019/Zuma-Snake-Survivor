extends Node2D
## 祖玛球：蛇身组成单元，带类型与颜色。见 docs/tech/class_zuma_ball.md

@export var ball_color: int = 0 ## 对应 Constants.BallColor
@export var ball_type: int = 0 ## 对应 Constants.BallType

@onready var _sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	_apply_color()

func set_ball_data(color: int, type: int = 0) -> void:
	ball_color = color
	ball_type = type
	_apply_color()

func _apply_color() -> void:
	if not _sprite:
		return
	# 占位：用 modulate 区分颜色，后续可换纹理
	var colors: Array[Color] = [
		Color.RED, Color.GREEN, Color.BLUE, Color.YELLOW
	]
	if ball_color >= 0 and ball_color < colors.size():
		_sprite.modulate = colors[ball_color]
	else:
		_sprite.modulate = Color.WHITE
