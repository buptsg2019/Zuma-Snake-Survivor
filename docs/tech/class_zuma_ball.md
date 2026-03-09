# 祖玛球（ZumaBall）

祖玛球是蛇身体的组成单元，带**类型**与**颜色**属性，参与消除与插入逻辑。详见 `docs/design/game_design.md`。

---

## 一、职责

- 存储单颗球的**类型（type）**与**颜色（color）**。
- 在场景中提供**显示节点**（Sprite2D / ColorRect 等），根据颜色/类型切换表现。
- 不单独处理碰撞：碰撞与消除由「蛇身球链」统一管理（见 [class_snake.md](class_snake.md)、[mechanic_elimination.md](mechanic_elimination.md)）。

---

## 二、数据定义

| 属性 | 类型 | 说明 |
|------|------|------|
| `ball_type` | enum/int | 球类型（可扩展：普通、特殊、炸弹等） |
| `ball_color` | enum/int | 球颜色，用于同色相邻判定（≥2 消除） |

颜色与类型建议在 Autoload 或 `res://scripts/constants.gd` 中定义为枚举，便于全局一致。

---

## 三、场景结构建议

- 根节点：**Node2D** 或 **Area2D**（若单球需参与碰撞检测）。
- 子节点：用于显示的 **Sprite2D** 或 **ColorRect**；脚本中根据 `ball_color` 设置 `modulate` 或切换纹理。

---

## 四、与蛇身的关系

- 蛇身 = 祖玛球的有序列表（数组），顺序表示从蛇头到蛇尾。
- 消除时从该列表中移除若干球，并可能触发连锁；远程敌命中时在指定索引**插入**一颗球（见 [mechanic_elimination.md](mechanic_elimination.md)）。
- 死亡条件之一：祖玛球个数 < 2（仅剩蛇头）。

---

## 五、相关文档

- [class_snake.md](class_snake.md) — 蛇身如何持有与管理祖玛球列表
- [mechanic_elimination.md](mechanic_elimination.md) — 消除规则与连锁、麻痹
