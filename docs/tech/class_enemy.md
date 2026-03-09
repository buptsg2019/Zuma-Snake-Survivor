# 敌人（Enemy）

敌人分为**近战**与**远程**两种；与蛇的交互见 `docs/design/game_design.md`。

---

## 一、敌人类型

| 类型 | 行为 | 与蛇的交互 |
|------|------|------------|
| **近战** | 朝蛇移动或定点，与蛇头发生碰撞 | 被蛇头**正面碰触**即被消灭，掉落奖励（经验等） |
| **远程** | 向蛇发射祖玛球，带预判瞄准 | 发射球命中蛇身后，在蛇身**对应位置插入一颗祖玛球**；瞄准蛇身上与发射球**同色**的球，按弹道速度**预判** |

---

## 二、近战敌人

- **职责**：在世界中生成、移动（可选）、与蛇头碰撞检测；死亡时生成掉落物。
- **场景**：Area2D 或 CharacterBody2D，碰撞层与蛇头交互；可挂脚本标识为 `enemy_melee`。
- **预留给小地图**：提供世界坐标或节点引用，供 Minimap 绘制「怪物」标记（见 [mechanic_camera_minimap.md](mechanic_camera_minimap.md)）。

---

## 三、远程敌人

- **职责**：
  - 选择目标：从蛇身中选取与「本次发射球颜色」相同的球，再根据**弹道速度**与蛇的移动计算**提前量**，得到发射方向或目标点。
  - 发射祖玛球（可复用 ZumaBall 场景或单独弹体场景），弹体飞行期间检测与蛇身段的碰撞；命中时调用蛇的 `insert_ball_at(index, ball_data)`。
- **预判公式思路**：目标球当前世界坐标 + 蛇在该段时间内的位移估计 → 预测命中点；弹道直线飞向该点。

---

## 四、共同接口建议

- `get_global_position()` — 供小地图与相机范围检测使用。
- `take_damage()` 或 `die()` — 近战被蛇头碰时调用；可统一由 GameWorld 或信号处理掉落生成。
- 远程敌：`fire_at_snake(snake_ref, ball_color)` 或类似，内部完成瞄准与发射。

---

## 五、相关文档

- [class_snake.md](class_snake.md) — 蛇身插入球接口
- [class_zuma_ball.md](class_zuma_ball.md) — 祖玛球数据
- [mechanic_camera_minimap.md](mechanic_camera_minimap.md) — 小地图标记
