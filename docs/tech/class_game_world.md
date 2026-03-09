# 游戏世界（GameWorld）

单局游戏的根场景，负责**地图、相机、蛇、敌人、奖励**的创建与生命周期。详见 `docs/design/game_design.md`、`docs/art/visual_design.md`。

---

## 一、职责

- **场景入口**：从主菜单「开始游戏」进入后加载本场景。
- **生成蛇**：实例化 Snake 场景，置于地图上；将蛇引用传给相机、小地图、敌人管理器。
- **相机**：Camera2D 跟随蛇头位置，**不旋转**（蛇头始终朝上、地图相对位移）。
- **地图**：无边界、可循环的无限地图（瓦片或重复块）；蛇头坐标对块取模实现循环（见 [mechanic_camera_minimap.md](mechanic_camera_minimap.md)）。
- **敌人与奖励**：在范围内生成近战/远程敌人；奖励可由敌人死亡或地图放置生成；列表/组供小地图查询。
- **蛇死亡**：监听蛇的死亡信号，切换结算界面或重生逻辑。
- **UI**：挂载 HUD（血条、经验、分数）、右上角小地图（Minimap）。

---

## 二、场景结构建议

```
GameWorld (Node2D 或 Node)
├── World (Node2D)           # 地图、蛇、敌人、奖励的父节点
│   ├── MapTiles / MapChunks
│   ├── Snake (实例化 snake.tscn)
│   ├── Enemies (Node2D，用于挂敌人实例)
│   └── Pickups (Node2D，用于挂奖励实例)
├── Camera2D                 # 跟随蛇头，不旋转
├── UI (CanvasLayer)
│   ├── HUD
│   └── Minimap              # 右上角小地图
└── GameWorld.gd
```

---

## 三、关键接口与信号

- **输入**：将玩家输入转发给蛇（或由蛇直接读 Input）；GameWorld 可在麻痹时屏蔽输入。
- **蛇死亡**：`snake.died` 或 `snake.death_condition_met` → GameWorld 显示结算、记分、返回主菜单或重新开始。
- **小地图**：GameWorld 或 Autoload 提供「当前视野 9 倍范围内的敌人/奖励列表」，Minimap 每帧或定时取数据并绘制点（见 [mechanic_camera_minimap.md](mechanic_camera_minimap.md)）。

---

## 四、相关文档

- [class_snake.md](class_snake.md)
- [class_enemy.md](class_enemy.md)
- [mechanic_camera_minimap.md](mechanic_camera_minimap.md)
