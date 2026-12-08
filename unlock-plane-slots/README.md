## 开发指南

1. 控制台命令[`updateequipments`]( https://hoi4.paradoxwikis.com/Troubleshooting )可以在不重启游戏的情况下重新加载 mod。

2. 根据本地化文件可知, 游戏现存副武器`fixed_auxiliary_weapon_slot`最大数量为 4，故从 5 开始添加；而特殊功能`special_type_slot_x`从 7 开始添加

3. 为了未来方便对比升级，都是复制粘贴的冗余，没有直接 inherit

### 流程

1. 将 mod 文件改名（比如去掉后缀 txt，没后缀不会作为 mod 加载；改名来加以区分）。
2. 将游戏源文件复制过来，将在该文件基础上修改。
3. 两个文件 diff 比对来找到要修改的位置。
4. 理解并修改。
5. 修改完成后删掉源 mod 文件（去掉后缀的那个
6. 开始 debug。启动参数加上`-debug`，编辑器打开'~/Documents/Paradox\ Interactive/Hearts\ of\ Iron\ IV/logs/error.log'. 走一遍流程确保没有错误。
7. **equipment 用同名覆盖、GUI 用 `_override` 后缀**：
   - `common/units/equipment/*.txt`（机型定义）用**与原版同名**（如 `plane_airframes.txt`）做文件级覆盖。**不要**加 `_override` 后缀——HOI4 会把不同名的 equipment 文件与原版**合并**，导致 `module_count_limit` 重复报 `"A limit for module X already exists"`、且 mod 的数量上限被原版覆盖而失效。
   - `interface/*.gui`（设计器界面）相反，**必须**用 `_override` 后缀（HOI4 GUI 的窗口级覆盖机制）。
   - 代价：equipment 同名覆盖不兼容其他改同文件的 mod（后者赢者通吃）；但 equipment 是整体定义、本就难与同类 mod 共存。



### 全部模块

```
# 战斗机武器
fighter_weapon
# 近距支援机武器
cas_weapon
# 海军轰炸机武器
nav_bomber_weapon
# 神风特攻机武器
kamikaze_bomber_weapon
# 战术轰炸武器
tac_weapon
# 战略轰炸武器
strat_weapon
# 侦察设备
recon_camera
# 布雷
mine_warfare_offense
# 扫雷
mine_warfare_defense

# 单引擎
plane_engine_type
# 双引擎
twin_plane_engine_type
# 三引擎
medium_plane_engine_type
# 四引擎
quad_large_plane_engine_type
# 单喷气式引擎
plane_jet_engine_type
# 双喷气式引擎
twin_plane_jet_engine_type
# 三喷气式引擎
medium_plane_jet_engine_type
# 四喷气式引擎
quad_large_plane_jet_engine_type
# 六喷气式引擎
large_plane_jet_engine_type
# 火箭引擎
plane_rocket_engine_type
# 特殊模块(小型) 
plane_special_module_small
# 特殊模块（中型）
plane_special_module_medium
# 特殊模块（大型）
plane_special_module_large
# 轰炸机瞄准具
plane_special_module_bomb_sights
# 无线电导航
plane_special_module_radio_navigation
# 空地雷达
plane_special_module_air_ground_radar
# 空空雷达
plane_special_module_air_air_radar
# 防御炮塔
plane_special_module_defense_turret
# 防御炮塔x2
plane_special_module_defense_turret_x2
```

## 解锁战机设计槽

修改了飞机设计器

- 上下两栏共至少增加了 14 个槽位，*不会影响原有槽位和其中的可选项*
- 模块数量十倍上限

我太懒，因此所有新增槽位都为万能槽位，可选的都有了，就由制造成本去限制吧。


### 修改涉及文件：

- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view.gui`

### Q&A

#### 虽然有槽位但是上锁了无法选择

存在 mod 冲突，检查其他哪些 mod 修改了`plane_airframes.txt`，结合 `README.md` 中的开发指南手动解决冲突。

#### AI 会使用这些槽位吗？

AI 只会使用预设模板，可以通过控制台`tag`验证这一事实。

#### 可以调整成本吗？

“成本”涉及到游戏原有的设计和 AI，是平衡的一部分，原谅我仍然保持对平衡的执念，我不太想在这个 mod 里改变这个。如果很多人需要会新建一个 mod。

#### 没有战略和战术武器吗？

现已在所有新增万能槽中加入战略武器（`strat_weapon`）与战术武器（`tac_weapon`）。

#### 可以为 xx 模组适配吗？

由于涉及到的每个文件覆盖面积很广，如果适配 mod 每次更新时工作量会非常大。所以不考虑适配各种 mod。如果您有兴趣，可以参考 mod 文件中的指南自行适配。不过您可以尝试调整本 mod 排序使其覆盖其他mod 相关内容，尝试是否正常运行。


### 开源与反馈

本 Mod 已在 GitHub 开源，源码、手动安装包、更新记录与问题反馈请访问：[starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods)。如果觉得好用，欢迎点个 Star。

## Unlock plane slots 

Modified the  Plane Designer  
- Added at least 14 additional slots in total across the upper and lower panels; *existing slots and their available options will not be affected*  
- Increased the maximum limit of modules by ten times  

I'm too lazy, so all newly added slots are universal slots. All available options are included, and the manufacturing cost will serve as the limiting factor instead.  


### Modified Files

- `common/units/equipment/plane_airframes.txt`  
- `interface/plane_designer_view.gui`  

### Q&A

#### Slots exist but are locked and unavailable for selection

This is caused by a mod conflict. Check which other mods have modified `plane_airframes.txt`, and manually resolve the conflict by referring to the development guidelines in `README.md`.  

#### Does the AI use the plane slots or do they just use preexisting designs?

AI only uses preset templates, and this fact can be verified via the `tag` command in the console.

#### Can the cost be adjusted?

The "cost" is tied to the game’s original design and AI, and it is part of the balance. I apologize, but I still hold a firm commitment to maintaining this balance, so I am reluctant to change this aspect in this mod. If there is significant demand for such an adjustment, I will create a new mod specifically for it.

#### Are there no strategic or tactical weapons?

Strategic weapons (`strat_weapon`) and tactical weapons (`tac_weapon`) have now been added to all newly added universal slots.

#### Can this mod be adapted for xx mod?

Since each file involved covers a wide area, adapting for other mods would require significant work with each update. Therefore, we do not plan to adapt for various mods. If you are interested, you can refer to the guidelines in the mod files to adapt it yourself. However, you can try adjusting the load order of this mod to override other mod-related content and see if it works properly.


### Source Code & Feedback

This mod is open source on GitHub. Source code, manual release downloads, and issue tracking are available at [starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods). Stars are always appreciated!

## Разблокировка слотов самолетов

Изменен конструктор самолетов

- Добавлено не менее 14 дополнительных слотов в верхней и нижней панелях; *существующие слоты и их доступные опции не будут затронуты*
- Увеличен максимальный лимит модулей в десять раз

Я слишком ленив, поэтому все новые слоты являются универсальными. Все доступные опции включены, а ограничивающим фактором будет стоимость производства.


### Измененные файлы

- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view.gui`

### Вопросы и ответы

#### Слоты существуют, но заблокированы и недоступны для выбора

Это вызвано конфликтом модов. Проверьте, какие другие моды изменили `plane_airframes.txt`, и вручную разрешите конфликт, обратившись к руководству по разработке в `README.md`.

#### Использует ли ИИ эти слоты или он использует только готовые шаблоны?

ИИ использует только предустановленные шаблоны, и этот факт можно проверить с помощью команды `tag` в консоли.

#### Можно ли настроить стоимость?

"Стоимость" связана с оригинальным дизайном игры и ИИ и является частью баланса. Я извиняюсь, но я по-прежнему привержен сохранению этого баланса, поэтому не хочу менять этот аспект в этом моде. Если будет значительный спрос на такую настройку, я создам отдельный мод специально для этого.

#### Нет стратегического и тактического оружия?

Стратегическое (`strat_weapon`) и тактическое (`tac_weapon`) оружие теперь добавлено во все новые универсальные слоты.

#### Можно ли адаптировать этот мод для xx мода?

Поскольку каждый задействованный файл охватывает большую область, адаптация для других модов потребует значительной работы при каждом обновлении. Поэтому мы не планируем адаптировать для различных модов. Если вы заинтересованы, вы можете обратиться к руководству в файлах мода, чтобы адаптировать его самостоятельно. Однако вы можете попробовать изменить порядок загрузки этого мода, чтобы он переопределял содержимое других модов, и посмотреть, работает ли это правильно.

### Исходный код и обратная связь

Мод открыт на GitHub. Исходный код, архивы для ручной установки и сообщения об ошибках доступны в репозитории [starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods). Будем рады вашей звезде на GitHub!
