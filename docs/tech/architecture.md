# 技术架构总览

本文档为技术文档**总览与索引**。游戏机制见 `docs/design/game_design.md`，美术与显示见 `docs/art/visual_design.md`。

---

## 一、项目现状

- **仓库**：Zuma-Snake-Survivor（Godot 4+）
- **当前**：主场景与基础脚本已有；游戏世界、蛇、祖玛球、敌人、小地图等按子文档实现。

---

## 二、文档索引

### 2.1 流程与规范

| 文档 | 说明 |
|------|------|
| [git_workflow.md](git_workflow.md) | 分支策略：master / pre / feature；feature 命名 `feat_YYYYmmDD_描述` |

### 2.2 核心类

| 文档 | 说明 |
|------|------|
| [class_zuma_ball.md](class_zuma_ball.md) | 祖玛球：类型、颜色、表现；蛇身组成单元 |
| [class_snake.md](class_snake.md) | 蛇：蛇头朝向与持续移动、轨迹、蛇身球链、死亡条件、插入/消除接口 |
| [class_enemy.md](class_enemy.md) | 敌人：近战（碰触击杀）/ 远程（发射球、预判、命中插入球） |
| [class_game_world.md](class_game_world.md) | 游戏世界：地图、相机、蛇/敌人/奖励、小地图挂载、死亡结算 |

### 2.3 关键机制

| 文档 | 说明 |
|------|------|
| [mechanic_elimination.md](mechanic_elimination.md) | 祖玛球消除：2 球同色、连锁消除、麻痹与减速、插入球 |
| [mechanic_camera_minimap.md](mechanic_camera_minimap.md) | 相机（不旋转、蛇头朝上）、无限循环地图、右上角小地图（9 倍视野、怪物/奖励标记） |

---

## 三、目录结构（Godot 4）

```
Zuma-Snake-Survivor/
├── project.godot
├── scenes/
│   ├── main/main.tscn
│   ├── game/game_world.tscn
│   ├── game/player/snake.tscn
│   ├── game/zuma/zuma_ball.tscn
│   ├── game/enemies/enemy.tscn
│   ├── ui/hud.tscn, minimap.tscn, level_up.tscn
│   └── menu/title.tscn
├── scripts/
│   ├── constants.gd          # 球颜色/类型枚举等
│   ├── main.gd, game_world.gd, snake.gd, zuma_ball.gd, enemy.gd
│   └── ui/minimap.gd, hud.gd
├── assets/
├── docs/design/, docs/art/, docs/tech/
└── addons/
```

命名：文件夹与资源 `snake_case`，场景内节点 `PascalCase`。

---

## 四、实现阶段（简要）

1. **阶段 1**：蛇（只控方向、持续前进）+ 蛇身祖玛球 + 2 球消除与连锁麻痹 + 三种死亡 + 不旋转相机。
2. **阶段 2**：无限循环地图、近战/远程敌人（含插入球与预判）。
3. **阶段 3**：右上角小地图、HUD、升级与结算。

细节实现见各 class / mechanic 子文档。

---

## 五、技术要点速查

- **蛇身**：轨迹数组 + 身体段插值；只改方向、持续前进。
- **消除**：同色相邻 ≥2 移除，再扫描连锁；多段消除时麻痹 + 减速。
- **相机**：跟随蛇头、不旋转 → 蛇头始终朝上。
- **小地图**：9 倍视野，不同点标记怪物/奖励。
- **远程敌**：同色球 + 弹道预判，命中后 `insert_ball_at`。
