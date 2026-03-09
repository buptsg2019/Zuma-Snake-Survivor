extends Control
## 右上角小地图：显示 9 倍视野内怪物与奖励分布，用不同点标记。见 docs/tech/mechanic_camera_minimap.md

@export var map_size_ratio: float = 3.0 ## 相对主视野的倍数（3 即 3x3=9 倍）

func _ready() -> void:
	custom_minimum_size = Vector2(200, 200)
	queue_redraw()

func _draw() -> void:
	# 占位：画一个边框表示小地图区域
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.2, 0.2, 0.3, 0.8), false)
	draw_rect(Rect2(Vector2.ONE, size - Vector2(2, 2)), Color(0.4, 0.4, 0.5), false)

## 由 GameWorld 或 Autoload 传入范围内敌人/奖励列表，在此绘制点
func update_markers(_enemies: Array, _pickups: Array) -> void:
	queue_redraw()
