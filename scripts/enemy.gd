extends Area2D
## 敌人基类：近战（碰触击杀） / 远程（发射球、预判、命中插入球）。见 docs/tech/class_enemy.md

enum EnemyType { MELEE, RANGED }

@export var enemy_type: EnemyType = EnemyType.MELEE

signal died

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# 与蛇头碰撞时由 GameWorld 或蛇头层检测；此处仅占位
	pass

func take_damage() -> void:
	die()

func die() -> void:
	died.emit()
	queue_free()

## 远程敌：向蛇身同色球预判发射。框架留空
func fire_at_snake(_snake_ref: Node, _ball_color: int) -> void:
	pass
