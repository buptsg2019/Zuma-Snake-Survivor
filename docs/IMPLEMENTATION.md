# 文档索引

本目录下按**游戏机制**、**美术表现**、**技术架构**拆分为三个子目录，便于分别维护与查阅。

| 目录 | 说明 | 主文档 |
|------|------|--------|
| **[design/](design/)** | 游戏机制设计 | [game_design.md](design/game_design.md) — 蛇的移动与身体、攻击方式、祖玛消除、敌人、死亡条件、地图与视野 |
| **[art/](art/)** | 美术与显示表现 | [visual_design.md](art/visual_design.md) — 蛇头始终朝上、摇杆与地图相对位移、右上角小地图（9 倍视野、怪物/奖励标记） |
| **[tech/](tech/)** | 技术架构与实现 | [architecture.md](tech/architecture.md) — 总览与索引；子文档：Git 工作流、祖玛球/蛇/敌人/GameWorld、消除与连锁、相机与小地图 |

开发时建议：先看 **design** 定规则，再看 **art** 定表现，最后按 **tech** 实现与迭代。
