## 开发指南

### 流程

1. 将 mod 文件改名（比如去掉后缀 txt，没后缀不会作为 mod 加载；改名来加以区分）。
2. 将游戏源文件复制过来，将在该文件基础上修改。
3. 两个文件 diff 比对来找到要修改的位置。
4. 理解并修改。
5. 修改完成后删掉源 mod 文件（去掉后缀的那个
6. 开始 debug。启动参数加上`-debug`，编辑器打开'~/Documents/Paradox\ Interactive/Hearts\ of\ Iron\ IV/logs/error.log'. 走一遍流程确保没有错误。
7. **equipment 用同名覆盖、GUI 用 `_override` 后缀**：
   - `common/units/equipment/*.txt`（机型定义）用**与原版同名**（如 `tank_chassis.txt`）做文件级覆盖。**不要**加 `_override` 后缀——HOI4 会把不同名的 equipment 文件与原版**合并**，导致 `module_count_limit` 重复报 `"A limit for module X already exists"`、且 mod 的数量上限被原版覆盖而失效。
   - `interface/*.gui`（设计器界面）相反，**必须**用 `_override` 后缀（HOI4 GUI 的窗口级覆盖机制）。
   - 代价：equipment 同名覆盖不兼容其他改同文件的 mod（后者赢者通吃）；但 equipment 是整体定义、本就难与同类 mod 共存。


控制台命令[`updateequipments`]( https://hoi4.paradoxwikis.com/Troubleshooting )可以在不重启游戏的情况下重新加载 mod。


## 解锁坦克设计槽

### 修改内容

- 坦克设计页面增加 8 个槽位，不影响原有槽位，不修改原有槽位。
- 每个槽位的可选项依照原有槽位复制而来
- 每个部件数量的上限扩展为 10 倍

针对特殊项目“陆地巡洋舰”:
- 取消“陆地巡洋舰”的 5 工厂限制
- “陆地巡洋舰”新增的槽位为万能槽位


### 修改涉及文件：

- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view.gui`

### Q&A

#### 虽然有槽位但是上锁了无法选择

存在 mod 冲突，检查其他哪些 mod 修改了`tank_chassis.txt`，结合 `README.md` 中的开发指南手动解决冲突。

#### AI 会使用这些槽位吗？

AI 只会使用预设模板，可以通过控制台`tag`验证这一事实。

#### 可以为 xx 模组适配吗？

由于涉及到的每个文件覆盖面积很广，如果适配 mod 每次更新时工作量会非常大。所以不考虑适配各种 mod。如果您有兴趣，可以参考 mod 文件中的指南自行适配。不过您可以尝试调整本 mod 排序使其覆盖其他mod 相关内容，尝试是否正常运行。

### 致谢

@[W123]( https://steamcommunity.com/profiles/76561198981406887/myworkshopfiles/ )的[解锁坦克设计栏]( https://steamcommunity.com/sharedfiles/filedetails/?id=3162367304 )

### 开源与反馈

本 Mod 已在 GitHub 开源，源码、手动安装包、更新记录与问题反馈请访问：[starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods)。如果觉得好用，欢迎点个 Star。

## Unlock tank slots

- Added 8 new slots to the tank designer. These additions do not affect or modify existing slots.
- The options for each new slot are copied from the original slots.
- The maximum count for each component has been increased by 10 times.

For the special project "Land Cruiser":
  - Removed the 5-factory limit of "Land Cruiser"
  - The newly added slots of "Land Cruiser" are universal slots

### Modified Files:

- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view.gui`

### Q&A

#### Slots exist but are locked and cannot be selected

There is a mod conflict. Check which other mods have modified `tank_chassis.txt` and manually resolve the conflict using the guidelines in the `README.md`.

#### Does the AI use the tank slots or does it just use preexisting designs?

AI only uses preset templates, and this fact can be verified via the `tag` command in the console.

#### Can this mod be adapted for xx mod?

Since each file involved covers a wide area, adapting for other mods would require significant work with each update. Therefore, we do not plan to adapt for various mods. If you are interested, you can refer to the guidelines in the mod files to adapt it yourself. However, you can try adjusting the load order of this mod to override other mod-related content and see if it works properly.

### Source Code & Feedback

This mod is open source on GitHub. Source code, manual release downloads, and issue tracking are available at [starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods). Stars are always appreciated!

## Русский

### Изменения

- Добавлено 8 новых слотов в конструкторе танков. Эти и нижеперечисленные изменения не затрагивают и не изменяют существующие слоты.
- Опции для каждого нового слота скопированы из оригинальных слотов.
- Максимальное количество каждого компонента увеличено в 10 раз.

Для специального проекта "Наземный крейсер":
  - Удалено ограничение в 5 заводов для "Наземного крейсера"
  - Новые слоты "Наземного крейсера" являются универсальными слотами

### Измененные файлы:

- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view.gui`

### Вопросы и ответы

#### Слоты существуют, но заблокированы и не могут быть выбраны

Произошел конфликт модов. Проверьте, какие другие моды изменили `tank_chassis.txt`, и вручную разрешите конфликт, используя руководства в `README.md`.

#### Использует ли ИИ эти слоты или он использует только готовые шаблоны?

ИИ использует только предустановленные шаблоны, и этот факт можно проверить с помощью команды `tag` в консоли.

#### Можно ли адаптировать этот мод для xx мода?

Поскольку каждый задействованный файл охватывает большую область, адаптация для других модов потребует значительной работы при каждом обновлении. Поэтому мы не планируем адаптировать для различных модов. Если вы заинтересованы, вы можете обратиться к руководствам в файлах мода, чтобы адаптировать его самостоятельно. Однако вы можете попробовать изменить порядок загрузки этого мода, чтобы он переопределял содержимое других модов, и проверить, работает ли он правильно.

### Исходный код и обратная связь

Мод открыт на GitHub. Исходный код, архивы для ручной установки и сообщения об ошибках доступны в репозитории [starmoor-hoi4-mods](https://github.com/starmoor/starmoor-hoi4-mods). Будем рады вашей звезде на GitHub!
