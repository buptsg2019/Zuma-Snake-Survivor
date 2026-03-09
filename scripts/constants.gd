extends Node
## 全局常量与枚举，供祖玛球、蛇、敌人等复用。
## 可通过 Autoload 挂载，或由各脚本直接 preload。

enum BallColor {
	RED,
	GREEN,
	BLUE,
	YELLOW,
	MAX
}

enum BallType {
	NORMAL,
	SPECIAL,
	MAX
}

## 死亡原因，供 GameWorld 结算
enum DeathReason {
	SELF_COLLISION,
	BODY_EMPTY,
	BALL_COUNT_LESS_THAN_TWO
}
