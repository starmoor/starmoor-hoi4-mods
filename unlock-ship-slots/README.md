
# 开发指南

## 规则

1. 图方便只修改第一个 `ship_hull_x` ，其余为继承
2. 下层 slot 命名为 `fixed_ship_slot_x` ，`x` 从 1 开始，上限无所谓，因为`x`比槽位多也不会显示。潜艇和驱逐舰的最下层槽位会少，因此它们的 `x` 的上限要大于 7。
3. 上层 slot 命名为 `mid_x_custom_slot` ，由于现有槽位的 `x` 最大为 3（根据本地化文件可知，现存中段自选装备数量最大为 3），`x` 应从 4 开始。
4. 之所以 slot 命名要以 `mid`、`fixed` 开头，是通过实验发现游戏可能是按照开头的这段来排序。
5. 控制台命令[`updateequipments`]( https://hoi4.paradoxwikis.com/Troubleshooting )可以在不重启游戏的情况下重新加载 mod。



### 流程

1. 将 mod 文件改名（比如去掉后缀 txt，没后缀不会作为 mod 加载；改名来加以区分）。
2. 将游戏源文件复制过来，将在该文件基础上修改。
3. 两个文件 diff 比对来找到要修改的位置。
4. 理解并修改。
5. 修改完成后删掉源 mod 文件（去掉后缀的那个
6. 开始 debug。启动参数加上`-debug`，编辑器打开'~/Documents/Paradox\ Interactive/Hearts\ of\ Iron\ IV/logs/error.log'. 走一遍流程确保没有错误。
7. **equipment 用同名覆盖、GUI 用 `_override` 后缀**：
   - `common/units/equipment/*.txt`（机型定义）用**与原版同名**（如 `ship_hull_cruiser.txt`）做文件级覆盖。**不要**加 `_override` 后缀——HOI4 会把不同名的 equipment 文件与原版**合并**，导致 `module_count_limit` 重复报 `"A limit for module X already exists"`、且 mod 的数量上限被原版覆盖而失效。
   - `interface/*.gui`（设计器界面）相反，**必须**用 `_override` 后缀（HOI4 GUI 的窗口级覆盖机制）。
   - 代价：equipment 同名覆盖不兼容其他改同文件的 mod（后者赢者通吃）；但 equipment 是整体定义、本就难与同类 mod 共存。

### 具体改动

#### 巡洋舰、驱逐舰、战列舰新增槽位中的可选项

```
# 中型炮组（非主力）
ship_light_medium_battery
# 重型炮组
ship_heavy_battery
# 超重型炮组
ship_super_heavy_battery
# 防空炮
ship_anti_air
# 火控系统
ship_fire_control_system
# 雷达
ship_radar
# 航空母舰引擎 最大 +60% +25%
carrier_ship_engine
# 航空母舰核能引擎
carrier_ship_nuclear_engine
# 重型装甲方案
ship_heavy_armor
# 反潜装备
ship_depth_charge
# 水雷（布雷）
ship_mine_layer
# 水雷（扫雷）
ship_mine_warfare
# 鱼雷发射器
ship_torpedo
# 飞机设施
ship_airplane_launcher
# 油箱
ship_extra_fuel_tank
```

其中驱逐舰没有重型炮组，驱逐舰+主力舰或者潜艇+主力舰的组合非法。


#### 潜艇

在常规舰艇的基础上增加了：

```
# 鱼雷舱
ship_torpedo_sub
# 甲板炮
ship_light_battery_sub
# 通气管
ship_sub_snorkel
# 涂层
ship_sub_coating
# 导弹发射器
ship_rocket
# 核导弹发射器
ship_nuclear_rocket
# 潜水航母机库（1.17 新增）
ship_submarine_deck_space

```

> 注：潜艇的水雷设备使用水面舰艇版本（`ship_mine_layer` 布雷 + `ship_mine_warfare` 扫雷），而非潜艇专用布雷模块 `ship_mine_layer_sub`，以便布雷与扫雷在设计师中归入同一分组。

#### 航母新增槽位中的可选项

在常规舰艇的基础上增加了：

```
# 机库
ship_deck_space
# 机库(冰航母)
big_ship_deck_space
```

冰航母原引擎槽位增加航母核动力引擎。

# Mod 介绍

## 解锁舰艇设计槽

修改了舰船设计器的槽位。

- 上下两栏共至少增加了 14 个槽位，*不会影响原有槽位和其中的可选项*。
- 调整主力舰标志图标位置
- 雷达、装甲等数量十倍上限。

值得注意的是，现在的潜艇可以搭载深水炸弹、舰炮、防空炮、潜艇航母机库，也就是说，单独的潜艇可以执行反潜、打击舰队、制空等任务。

### 涉及修改的文件：

- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview.gui`

### Q&A

#### 虽然有槽位但是上锁了无法选择

存在 mod 冲突，检查其他哪些 mod 修改了`ship_hull_x.txt`，结合 `README.md` 中的指南手动解决冲突。

#### AI 会使用这些槽位吗？

AI 只会使用预设模板，可以通过控制台`tag`验证这一事实。

#### 可以为适配 xx 模组吗？

由于涉及到的每个文件覆盖面积很广，如果适配 mod 每次更新时工作量会非常大。所以不考虑适配各种 mod。如果您有兴趣，可以参考 mod 文件中的指南自行适配。不过您可以尝试调整本 mod 排序使其覆盖其他mod 相关内容，尝试是否正常运行。

### 开源与反馈

本 Mod 已在 GitHub 开源，源码、手动安装包、更新记录与问题反馈请访问：[starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods)。如果觉得好用，欢迎点个 Star。
