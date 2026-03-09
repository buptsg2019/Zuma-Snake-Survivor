# 蛇（Snake）

蛇由**蛇头**与**蛇身（祖玛球链）**组成；玩家只控制朝向，蛇持续前进。详见 `docs/design/game_design.md`、`docs/art/visual_design.md`。

---

## 一、职责

- **蛇头**：接收输入改变**朝向**，按当前方向**持续移动**；每帧或定时将位置写入轨迹历史。
- **蛇身**：维护祖玛球有序列表，每颗球沿**轨迹历史**插值跟随；蛇头在画面中始终朝上，由相机不旋转实现（见 [mechanic_camera_minimap.md](mechanic_camera_minimap.md)）。
- **碰撞**：蛇头与身体段碰撞层检测，相碰即死亡；并检测「球数 < 2」与「身体被完全消除」。
- **消除与插入**：委托给球链逻辑（消除、连锁、麻痹）；支持在指定索引插入一颗球（远程敌命中）。

---

## 二、核心数据与接口

| 数据/接口 | 说明 |
|-----------|------|
| `head_position` / `head_rotation` | 蛇头在世界中的位置与朝向（仅逻辑；画面中头始终朝上） |
| `move_direction` | 当前前进方向（Vector2 或角度），由输入更新 |
| `trajectory: PackedVector2Array` | 轨迹点历史，用于身体段插值 |
| `body_balls: Array[ZumaBallData]` 或节点列表 | 蛇身祖玛球（数据或场景节点），顺序 = 头→尾 |
| `speed` / `speed_paralyzed` | 正常速度与麻痹时减速 |
| `is_paralyzed: bool` | 是否处于麻痹（连锁消除中），为 true 时不可改方向、使用减速 |

接口建议：

- `set_direction(direction)` — 仅非麻痹时更新 `move_direction`。
- `get_ball_at_index(i)` — 取第 i 颗球（用于消除、插入、远程敌瞄准）。
- `insert_ball_at(index, ball_data)` — 在索引 index 处插入一颗球（远程敌命中）。
- `remove_balls_in_range(from, to)` — 消除一段球（由消除逻辑调用）。
- `check_self_collision()` / `check_death()` — 碰自身、球数 < 2、身体全消。

---

## 三、场景结构建议

- 根节点：**Node2D**（Snake）。
- 子节点：
  - **Head**：CharacterBody2D 或 Area2D，负责移动与碰撞检测。
  - **BodyContainer**：Node2D，用于挂载或生成身体段（祖玛球实例）；或由脚本动态实例化 ZumaBall 场景并排列。

轨迹不一定要有可见节点，用数组在脚本中维护即可；身体段位置每帧根据轨迹插值更新。

---

## 四、死亡条件（汇总）

1. 蛇头与身体段碰撞。
2. 祖玛球个数 < 2。
3. 身体被完全消除（列表为空或仅剩头）。

死亡时通知 GameWorld，切换结算或重生逻辑。

---

## 五、相关文档

- [class_zuma_ball.md](class_zuma_ball.md) — 祖玛球数据与表现
- [mechanic_elimination.md](mechanic_elimination.md) — 消除、连锁、麻痹
- [mechanic_camera_minimap.md](mechanic_camera_minimap.md) — 相机不旋转、蛇头朝上
