// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDEBUG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDEBUG~

IF ~~ THEN BEGIN 0 // from: 1.6
  SAY #68955 /* ~[ОТЛАДКА]*ГЛАВНОЕ МЕНЮ/ТЕСТ* Не используйте без инструкций.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~SetAreaScript("debugare",OVERRIDE)
SetGlobal("bd_debug_script","global",9)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  False()
~ THEN REPLY #65281 /* ~10~ */ DO ~CreateCreature("bdtest1",[2530.3620],N)
CreateCreature("bdtest1",[2660.3620],N)
CreateCreature("bdtest2",[2790.3620],N)
CreateCreature("bdtest2",[2920.3620],N)
CreateCreature("bdtest3",[3050.3620],N)
CreateCreature("bdtest3",[3180.3620],N)
CreateCreature("otyugh",[2530.3580],S)
CreateCreature("otyugh",[2660.3580],S)
CreateCreature("otyugh",[2790.3580],S)
CreateCreature("otyugh",[2920.3580],S)
CreateCreature("otyugh",[3050.3580],S)
CreateCreature("otyugh",[3180.3580],S)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",690)
~ THEN BEGIN 1 // from: 0.0 2.0 3.0 11.0 25.0 26.0
  SAY #65227 /* ~[ОТЛАДКА]*ГЛАВНОЕ МЕНЮ* Добро пожаловать в меню разработчиков Врата Балдура: Осада Драконьего Копья!~ */
  IF ~~ THEN REPLY #65228 /* ~[ОТЛАДКА]Ход сюжетной линии.~ */ GOTO 3
  IF ~~ THEN REPLY #65229 /* ~Изменение параметров главного персонажа.~ */ GOTO 11
  IF ~~ THEN REPLY #65230 /* ~Изменение спутников.~ */ GOTO 25
  IF ~~ THEN REPLY #65231 /* ~Управление инвентарём.~ */ GOTO 26
  IF ~~ THEN REPLY #65232 /* ~Сохранение игры.~ */ GOTO 2
  IF ~~ THEN REPLY #65233 /* ~Убрать туман войны.~ */ DO ~Explore()
~ EXIT
  IF ~~ THEN REPLY #68956 /* ~[ОТЛАДКА]Опция тестирования пользовательских скриптов.~ */ GOTO 0
  IF ~~ THEN REPLY #70035 /* ~[ОТРАБОТКА] Произнесение заклинания Дальнозоркости.~ */ DO ~ReallyForceSpell(Myself,WIZARD_FAR_SIGHT)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.4
  SAY #65235 /* ~*ГЛАВНОЕ МЕНЮ/СОХРАНЕНИЕ* Предыдущее сохранение игры будет потеряно. Какой слот хотите переписать?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~~ THEN REPLY #65237 /* ~Быстрое сохранение.~ */ DO ~SaveGame(1)
~ EXIT
  IF ~~ THEN REPLY #65238 /* ~Автосохранение ToB.~ */ DO ~SaveGame(3)
~ EXIT
  IF ~~ THEN REPLY #65239 /* ~Быстрое сохранение ToB.~ */ DO ~SaveGame(4)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 4.0 5.0 6.0 7.0 8.0 9.0 10.0
  SAY #65240 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ* Здесь вы можете пропустить часть сюжетной линии и перейти к следующим главам. Выберите, куда вы хотите перейти.

ВНИМАНИЕ: Вы можете перейти только к следующим главам, не к предыдущим! Избегайте пользоваться этой функции во время боя или в роликах! Избегайте возврата назад!~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",55)
~ THEN REPLY #65241 /* ~(Глава 7) Пролог.~ */ GOTO 4
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65242 /* ~(Глава 8) Мост Прибрежного Пути.~ */ GOTO 5
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65243 /* ~(Глава 9) Мост Боарескира.~ */ GOTO 6
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",390)
~ THEN REPLY #65244 /* ~(Глава 10) Осадный лагерь союзников.~ */ GOTO 7
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",405)
~ THEN REPLY #65245 /* ~(Глава 11) Битва за замок Драконьего Копья.~ */ GOTO 8
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",480)
~ THEN REPLY #65246 /* ~(Глава 12) Авернус.~ */ GOTO 9
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",592)
~ THEN REPLY #65247 /* ~(Глава 13) Эпилог.~ */ GOTO 10
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #65248 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА7* Глава 7 включает часть игры между началом кампании Осады Драконьего Копья и прибытием к мосту Прибрежного Пути.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65249 /* ~Перейти к нападению убийц в Герцогском Дворце.~ */ DO ~SetGlobal("bd_debug_move_to_bg","global",1)
SetCutSceneLite(TRUE)
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",55)
~ THEN REPLY #65250 /* ~Перейти к отбытию из Врат Балдура.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_move_to_bg_leave","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #65251 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА8* Глава 8 включает в себя события в районе моста Прибрежного Пути.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65252 /* ~Перейти к прибытию в район моста Прибрежного Пути.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_move_to_twc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65252 /* ~Перейти к прибытию в район моста Прибрежного Пути.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_move_to_twc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.3
  SAY #65253 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА9* Глава 9 включает в себя события в районе Боарескирского моста.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65254 /* ~Перейти к прибытию в Лес Когтей Тролля.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_reveal_bf","global",1)
SetGlobal("bd_debug_move_to_bf","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65254 /* ~Перейти к прибытию в Лес Когтей Тролля.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_reveal_bf","global",1)
SetGlobal("bd_debug_move_to_bf","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65254 /* ~Перейти к прибытию в Лес Когтей Тролля.~ */ DO ~SetGlobal("bd_debug_reveal_bf","global",1)
SetGlobal("bd_debug_move_to_bf","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.4
  SAY #65255 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА10* Глава 10 включает в себя события, которые происходит между прибытием в осадный лагерь союзников и битвой за Замок Драконьего Копья.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65256 /* ~Перейти к прибытию в осадный лагерь союзников.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_asc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65256 /* ~Перейти к прибытию в осадный лагерь союзников.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_asc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65256 /* ~Перейти к прибытию в осадный лагерь союзников.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_asc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",296)
~ THEN REPLY #65256 /* ~Перейти к прибытию в осадный лагерь союзников.~ */ DO ~SetGlobal("bd_debug_move_to_asc","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65257 /* ~Перейти к битве за осадный лагерь.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dota","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65257 /* ~Перейти к битве за осадный лагерь.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dota","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65257 /* ~Перейти к битве за осадный лагерь.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dota","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",390)
~ THEN REPLY #65257 /* ~Перейти к битве за осадный лагерь.~ */ DO ~SetGlobal("bd_debug_move_to_dota","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.5
  SAY #65258 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА11* Глава 11 включает в себя битву за Замок Драконьего Копья.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65259 /* ~Перейти к сцене перед прибытием на поле битвы за Замок Драконьего Копья.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_siege","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65259 /* ~Перейти к сцене перед прибытием на поле битвы за Замок Драконьего Копья.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_siege","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65259 /* ~Перейти к сцене перед прибытием на поле битвы за Замок Драконьего Копья.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_siege","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",405)
~ THEN REPLY #65259 /* ~Перейти к сцене перед прибытием на поле битвы за Замок Драконьего Копья.~ */ DO ~SetGlobal("bd_debug_move_to_siege","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.6
  SAY #65260 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА12* Глава 10 включает в себя события в Авернусе.
ПРИМЕЧАНИЕ: По техническим причинам вы можете перейти только к концу главы 11, непосредственно перед сценой открытия портала.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65261 /* ~Перейти к сцене открытия портала.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_portal","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65261 /* ~Перейти к сцене открытия портала.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_portal","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65261 /* ~Перейти к сцене открытия портала.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_portal","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",480)
~ THEN REPLY #65261 /* ~Перейти к сцене открытия портала.~ */ DO ~SetGlobal("bd_debug_move_to_portal","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.7
  SAY #65262 /* ~*ГЛАВНОЕ МЕНЮ/ИСТОРИЯ/ГЛАВА13* Глава 11 включает в себя события после возвращения из Авернуса.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 3
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65263 /* ~Перейти к сцене воображаемого убийства.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dream","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65263 /* ~Перейти к сцене воображаемого убийства.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dream","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65263 /* ~Перейти к сцене воображаемого убийства.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_dream","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",590)
~ THEN REPLY #65263 /* ~Перейти к сцене воображаемого убийства.~ */ DO ~SetGlobal("bd_debug_move_to_dream","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",0)
GlobalLT("bd_plot","global",51)
~ THEN REPLY #65264 /* ~Перейти к заключению в тюрьму Пламенного Кулака.~ */ DO ~SetGlobal("bd_debug_clear_bgee_party","global",1)
SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_cell","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",50)
GlobalLT("bd_plot","global",65)
~ THEN REPLY #65264 /* ~Перейти к заключению в тюрьму Пламенного Кулака.~ */ DO ~SetGlobal("bd_debug_change_wmp","global",1)
SetGlobal("bd_debug_add_twc_npcs","global",1)
SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_cell","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",100)
GlobalLT("bd_plot","global",199)
~ THEN REPLY #65264 /* ~Перейти к заключению в тюрьму Пламенного Кулака.~ */ DO ~SetGlobal("bd_debug_add_bf_npcs","global",1)
SetGlobal("bd_debug_move_to_cell","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~  GlobalGT("bd_plot","global",200)
GlobalLT("bd_plot","global",592)
~ THEN REPLY #65264 /* ~Перейти к заключению в тюрьму Пламенного Кулака.~ */ DO ~SetGlobal("bd_debug_move_to_cell","global",1)
StartCutSceneMode()
StartCutSceneEx("bddebug",TRUE)
~ EXIT
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.1 12.0 19.0 19.1 19.2 19.3 19.4 19.5 19.6 19.7 19.8 19.9 20.0 20.1 20.2 20.3 20.4 20.5 20.6 20.7 20.8 20.9 20.10 20.11 20.12 20.13 21.0 21.1 21.2 22.0 22.1 22.2 22.3 22.4 22.5 22.6 22.7 23.0 23.1 23.2 24.0 24.1 24.2 24.3 24.4 24.5 24.6 24.7 24.8 24.9 24.10 24.11 24.12 24.13 24.14 24.15 24.16 24.17 24.18 24.19 24.20
  SAY #65265 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ* Здесь вы можете изменить большинство характеристик вашего персонажа.
ВНИМАНИЕ: Любые изменения, сделанные через этот интерфейс, являются постоянными!~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~~ THEN REPLY #65266 /* ~Изменить опыт.~ */ GOTO 12
  IF ~~ THEN REPLY #65267 /* ~Изменить мировоззрение.~ */ GOTO 19
  IF ~~ THEN REPLY #65268 /* ~Изменить класс.~ */ GOTO 20
  IF ~~ THEN REPLY #65269 /* ~Изменить кит.~ */ GOTO 21
  IF ~~ THEN REPLY #65270 /* ~Изменить расу.~ */ GOTO 22
  IF ~~ THEN REPLY #65271 /* ~Изменить пол.~ */ GOTO 23
  IF ~~ THEN REPLY #70406 /* ~[ОТЛАДКА] Изменить мою репутацию.~ */ GOTO 24
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.1 13.0 13.1 13.2 13.3 13.4 13.5 13.6 13.7 13.8 13.9 13.10 13.11 14.0 14.1 14.2 14.3 14.4 14.5 14.6 14.7 14.8 14.9 14.10 14.11 15.0 15.1 15.2 15.3 15.4 15.5 15.6 15.7 15.8 15.9 15.10 15.11 16.0 16.1 16.2 16.3 16.4 16.5 16.6 16.7 16.8 16.9 16.10 16.11 17.0 17.1 17.2 17.3 17.4 17.5 17.6 17.7 17.8 17.9 17.10 17.11 18.0 18.1 18.2 18.3 18.4 18.5 18.6 18.7 18.8 18.9 18.10 18.11
  SAY #65272 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ* Какой параметр вы хотите изменить?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~~ THEN REPLY #65273 /* ~Сила.~ */ GOTO 13
  IF ~~ THEN REPLY #65274 /* ~Ловкость.~ */ GOTO 14
  IF ~~ THEN REPLY #65275 /* ~Телосложение.~ */ GOTO 15
  IF ~~ THEN REPLY #65276 /* ~Интеллект.~ */ GOTO 16
  IF ~~ THEN REPLY #65277 /* ~Мудрость.~ */ GOTO 17
  IF ~~ THEN REPLY #65278 /* ~Харизма.~ */ GOTO 18
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #65279 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/СИЛА* Какую вы хотите установить силу?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,STR,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,STR,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,STR,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,STR,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,STR,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,STR,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,STR,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,STR,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,STR,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,STR,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,STR,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #65291 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/ЛОВКОСТЬ* Какую вы хотите установить ловкость?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,DEX,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,DEX,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,DEX,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,DEX,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,DEX,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,DEX,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,DEX,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,DEX,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,DEX,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,DEX,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,DEX,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.3
  SAY #65292 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/ТЕЛОСЛОЖЕНИЕ* Какое вы хотите установить телосложение?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,CON,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,CON,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,CON,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,CON,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,CON,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,CON,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,CON,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,CON,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,CON,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,CON,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,CON,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 12.4
  SAY #65293 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/ИНТЕЛЛЕКТ* Какой вы хотите установить интеллект?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,INT,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,INT,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,INT,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,INT,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,INT,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,INT,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,INT,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,INT,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,INT,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,INT,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,INT,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.5
  SAY #65294 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/МУДРОСТЬ* Какую вы хотите установить мудрость?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,WIS,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,WIS,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,WIS,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,WIS,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,WIS,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,WIS,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,WIS,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,WIS,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,WIS,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,WIS,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,WIS,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 12.6
  SAY #65295 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПАРАМЕТРЫ/ХАРИЗМА* Какую вы хотите установить харизму?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 12
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ChangeStat(Myself,CHR,9,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ChangeStat(Myself,CHR,10,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ChangeStat(Myself,CHR,11,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ChangeStat(Myself,CHR,12,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ChangeStat(Myself,CHR,13,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ChangeStat(Myself,CHR,14,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ChangeStat(Myself,CHR,15,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ChangeStat(Myself,CHR,16,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ChangeStat(Myself,CHR,17,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ChangeStat(Myself,CHR,18,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ChangeStat(Myself,CHR,19,SET)
~ GOTO 12
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.2
  SAY #65296 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/МИРОВОЗЗРЕНИЕ* Какое вы хотите установить мировоззрение?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~  !Alignment(Myself,LAWFUL_GOOD)
~ THEN REPLY #65297 /* ~Законопослушный добрый.~ */ DO ~ChangeAlignment(Myself,LAWFUL_GOOD)
~ GOTO 11
  IF ~  !Alignment(Myself,NEUTRAL_GOOD)
~ THEN REPLY #65298 /* ~Нейтрально добрый.~ */ DO ~ChangeAlignment(Myself,NEUTRAL_GOOD)
~ GOTO 11
  IF ~  !Alignment(Myself,CHAOTIC_GOOD)
~ THEN REPLY #65299 /* ~Хаотичный добрый.~ */ DO ~ChangeAlignment(Myself,CHAOTIC_GOOD)
~ GOTO 11
  IF ~  !Alignment(Myself,LAWFUL_NEUTRAL)
~ THEN REPLY #65300 /* ~Законопослушный нейтральный.~ */ DO ~ChangeAlignment(Myself,LAWFUL_NEUTRAL)
~ GOTO 11
  IF ~  !Alignment(Myself,NEUTRAL)
~ THEN REPLY #65301 /* ~Истинно нейтральный.~ */ DO ~ChangeAlignment(Myself,NEUTRAL)
~ GOTO 11
  IF ~  !Alignment(Myself,CHAOTIC_NEUTRAL)
~ THEN REPLY #65302 /* ~Хаотичный нейтральный.~ */ DO ~ChangeAlignment(Myself,CHAOTIC_NEUTRAL)
~ GOTO 11
  IF ~  !Alignment(Myself,LAWFUL_EVIL)
~ THEN REPLY #65303 /* ~Законопослушный злой.~ */ DO ~ChangeAlignment(Myself,LAWFUL_EVIL)
~ GOTO 11
  IF ~  !Alignment(Myself,NEUTRAL_EVIL)
~ THEN REPLY #65304 /* ~Нейтральный злой.~ */ DO ~ChangeAlignment(Myself,NEUTRAL_EVIL)
~ GOTO 11
  IF ~  !Alignment(Myself,CHAOTIC_EVIL)
~ THEN REPLY #65305 /* ~Хаотичный злой.~ */ DO ~ChangeAlignment(Myself,CHAOTIC_EVIL)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 11.3
  SAY #65306 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/КЛАСС* Какой вы хотите установить класс?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~  !Class(Myself,MAGE)
~ THEN REPLY #65307 /* ~Маг.~ */ DO ~ChangeClass(Myself,MAGE)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,FIGHTER)
~ THEN REPLY #65308 /* ~Воин.~ */ DO ~ChangeClass(Myself,FIGHTER)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,CLERIC)
~ THEN REPLY #65309 /* ~Священник.~ */ DO ~ChangeClass(Myself,CLERIC)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,THIEF)
~ THEN REPLY #65310 /* ~Вор.~ */ DO ~ChangeClass(Myself,THIEF)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,BARD)
~ THEN REPLY #65311 /* ~Бард.~ */ DO ~ChangeClass(Myself,BARD)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,PALADIN)
~ THEN REPLY #65312 /* ~Паладин.~ */ DO ~ChangeClass(Myself,PALADIN)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,DRUID)
~ THEN REPLY #65313 /* ~Друид.~ */ DO ~ChangeClass(Myself,DRUID)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,RANGER)
~ THEN REPLY #65314 /* ~Следопыт.~ */ DO ~ChangeClass(Myself,RANGER)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,SORCERER)
~ THEN REPLY #65315 /* ~Волшебник.~ */ DO ~ChangeClass(Myself,SORCERER)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,MONK)
~ THEN REPLY #65316 /* ~Монах.~ */ DO ~ChangeClass(Myself,MONK)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  !Class(Myself,SHAMAN)
~ THEN REPLY #65317 /* ~Шаман.~ */ DO ~ChangeClass(Myself,SHAMAN)
AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  Class(Myself,FIGHTER)
!Kit(Myself,BARBARIAN)
~ THEN REPLY #65318 /* ~Варвар.~ */ DO ~AddKit(BARBARIAN)
~ GOTO 11
  IF ~  !Class(Myself,FIGHTER)
~ THEN REPLY #65318 /* ~Варвар.~ */ DO ~ChangeClass(Myself,FIGHTER)
AddKit(BARBARIAN)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 11.4
  SAY #65319 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/КИТ* Какой вы хотите установить кит?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~  !Kit(Myself,MAGESCHOOL_GENERALIST)
~ THEN REPLY #65320 /* ~Нет кита.~ */ DO ~AddKit(MAGESCHOOL_GENERALIST)
~ GOTO 11
  IF ~  Class(Myself,PALADIN)
!Kit(Myself,Blackguard)
~ THEN REPLY #65321 /* ~Чёрный страж.~ */ DO ~AddKit(Blackguard)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 11.5
  SAY #65322 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/РАСА* Какую вы хотите установить расу?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~  !Race(Myself,HUMAN)
~ THEN REPLY #65323 /* ~Человек.~ */ DO ~ChangeRace(Myself,HUMAN)
~ GOTO 11
  IF ~  !Race(Myself,ELF)
~ THEN REPLY #65324 /* ~Эльф.~ */ DO ~ChangeRace(Myself,ELF)
~ GOTO 11
  IF ~  !Race(Myself,HALF_ELF)
~ THEN REPLY #65325 /* ~Полуэльф.~ */ DO ~ChangeRace(Myself,HALF_ELF)
~ GOTO 11
  IF ~  !Race(Myself,DWARF)
~ THEN REPLY #65326 /* ~Дворф.~ */ DO ~ChangeRace(Myself,DWARF)
~ GOTO 11
  IF ~  !Race(Myself,HALFLING)
~ THEN REPLY #65327 /* ~Полурослик.~ */ DO ~ChangeRace(Myself,HALFLING)
~ GOTO 11
  IF ~  !Race(Myself,GNOME)
~ THEN REPLY #65328 /* ~Гном.~ */ DO ~ChangeRace(Myself,GNOME)
~ GOTO 11
  IF ~  !Race(Myself,HALFORC)
~ THEN REPLY #65329 /* ~Полуорк.~ */ DO ~ChangeRace(Myself,HALFORC)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 11.6
  SAY #65330 /* ~*ГЛАВНОЕ МЕНЮ/ПЕРСОНАЖ/ПОЛ* Какой вы хотите установить пол?~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~  !Gender(Myself,MALE)
~ THEN REPLY #65331 /* ~Мужской.~ */ DO ~ChangeGender(Myself,MALE)
~ GOTO 11
  IF ~  !Gender(Myself,FEMALE)
~ THEN REPLY #65332 /* ~Женский.~ */ DO ~ChangeGender(Myself,FEMALE)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 11.7
  SAY #70407 /* ~[ОТЛАДКА]*MAIN/PC/REPUTATION* Выберите репутацию для замены.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 11
  IF ~~ THEN REPLY #70408 /* ~1~ */ DO ~ReputationInc(20)
ReputationInc(-19)
~ GOTO 11
  IF ~~ THEN REPLY #70409 /* ~2~ */ DO ~ReputationInc(20)
ReputationInc(-18)
~ GOTO 11
  IF ~~ THEN REPLY #70410 /* ~3~ */ DO ~ReputationInc(20)
ReputationInc(-17)
~ GOTO 11
  IF ~~ THEN REPLY #70411 /* ~4~ */ DO ~ReputationInc(20)
ReputationInc(-16)
~ GOTO 11
  IF ~~ THEN REPLY #70412 /* ~5~ */ DO ~ReputationInc(20)
ReputationInc(-15)
~ GOTO 11
  IF ~~ THEN REPLY #70413 /* ~6~ */ DO ~ReputationInc(20)
ReputationInc(-14)
~ GOTO 11
  IF ~~ THEN REPLY #70414 /* ~7~ */ DO ~ReputationInc(20)
ReputationInc(-13)
~ GOTO 11
  IF ~~ THEN REPLY #70415 /* ~8~ */ DO ~ReputationInc(20)
ReputationInc(-12)
~ GOTO 11
  IF ~~ THEN REPLY #65280 /* ~9~ */ DO ~ReputationInc(20)
ReputationInc(-11)
~ GOTO 11
  IF ~~ THEN REPLY #65281 /* ~10~ */ DO ~ReputationInc(20)
ReputationInc(-10)
~ GOTO 11
  IF ~~ THEN REPLY #65282 /* ~11~ */ DO ~ReputationInc(20)
ReputationInc(-9)
~ GOTO 11
  IF ~~ THEN REPLY #65283 /* ~12~ */ DO ~ReputationInc(20)
ReputationInc(-8)
~ GOTO 11
  IF ~~ THEN REPLY #65284 /* ~13~ */ DO ~ReputationInc(20)
ReputationInc(-7)
~ GOTO 11
  IF ~~ THEN REPLY #65285 /* ~14~ */ DO ~ReputationInc(20)
ReputationInc(-6)
~ GOTO 11
  IF ~~ THEN REPLY #65286 /* ~15~ */ DO ~ReputationInc(20)
ReputationInc(-5)
~ GOTO 11
  IF ~~ THEN REPLY #65287 /* ~16~ */ DO ~ReputationInc(20)
ReputationInc(-4)
~ GOTO 11
  IF ~~ THEN REPLY #65288 /* ~17~ */ DO ~ReputationInc(20)
ReputationInc(-3)
~ GOTO 11
  IF ~~ THEN REPLY #65289 /* ~18~ */ DO ~ReputationInc(20)
ReputationInc(-2)
~ GOTO 11
  IF ~~ THEN REPLY #65290 /* ~19~ */ DO ~ReputationInc(20)
ReputationInc(-1)
~ GOTO 11
  IF ~~ THEN REPLY #70416 /* ~20~ */ DO ~ReputationInc(20)
~ GOTO 11
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 1.2 25.1 25.2
  SAY #65333 /* ~*ГЛАВНОЕ МЕНЮ/ГРУППА* Здесь вы можете изменить состояние других персонажей группы.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~~ THEN REPLY #65334 /* ~Вылечить всех в группе и сделать их отдохнувшими.~ */ DO ~ApplySpellRES("bdrejuve",Player1)
ApplySpellRES("bdrejuve",Player2)
ApplySpellRES("bdrejuve",Player3)
ApplySpellRES("bdrejuve",Player4)
ApplySpellRES("bdrejuve",Player5)
ApplySpellRES("bdrejuve",Player6)
~ GOTO 25
  IF ~~ THEN REPLY #65335 /* ~Сделать всех в группе невидимыми.~ */ DO ~ApplySpell(Player1,WIZARD_INVISIBILITY)
ApplySpell(Player2,WIZARD_INVISIBILITY)
ApplySpell(Player3,WIZARD_INVISIBILITY)
ApplySpell(Player4,WIZARD_INVISIBILITY)
ApplySpell(Player5,WIZARD_INVISIBILITY)
ApplySpell(Player6,WIZARD_INVISIBILITY)
~ GOTO 25
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 1.3 26.1 26.2 26.3 26.4 26.5 26.6 26.7 26.8
  SAY #65336 /* ~*ГЛАВНОЕ МЕНЮ/ИНВЕНТАРЬ* Здесь вы можете изменить инвентарь персонажей группы и добавить различные предметы.~ */
  IF ~~ THEN REPLY #65236 /* ~*Назад*~ */ GOTO 1
  IF ~~ THEN REPLY #65398 /* ~[ОТЛАДКА] Сделать всех в группе неуязвимыми.~ */ DO ~GiveItemCreate("godbow",Player2,0,0,0)
GiveItemCreate("godbow",Player3,0,0,0)
GiveItemCreate("godbow",Player4,0,0,0)
GiveItemCreate("godbow",Player5,0,0,0)
GiveItemCreate("godbow",Player6,0,0,0)
GiveItemCreate("godbow",Player1,0,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65337 /* ~Сделать всех в группе неуязвимыми.~ */ DO ~GiveItemCreate("princess",Player2,0,0,0)
ActionOverride(Player2,FillSlot(SLOT_RING_LEFT))
GiveItemCreate("princess",Player3,0,0,0)
ActionOverride(Player3,FillSlot(SLOT_RING_LEFT))
GiveItemCreate("princess",Player4,0,0,0)
ActionOverride(Player4,FillSlot(SLOT_RING_LEFT))
GiveItemCreate("princess",Player5,0,0,0)
ActionOverride(Player5,FillSlot(SLOT_RING_LEFT))
GiveItemCreate("princess",Player6,0,0,0)
ActionOverride(Player6,FillSlot(SLOT_RING_LEFT))
GiveItemCreate("princess",Player1,0,0,0)
ActionOverride(Player1,FillSlot(SLOT_RING_LEFT))
~ GOTO 26
  IF ~~ THEN REPLY #65338 /* ~10 зелий улучшенного лечения.~ */ DO ~GiveItemCreate("potn52",Player1,10,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65339 /* ~10 зелий невидимости.~ */ DO ~GiveItemCreate("potn10",Player1,10,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65340 /* ~Сапоги скорости.~ */ DO ~GiveItemCreate("boot01",Player1,0,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65341 /* ~Форма освободителя (должна присутствовать для некоторых диалогов).~ */ DO ~GiveItemCreate("bdchan03",Player1,0,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65342 /* ~Печать Каэлар (должна присутствовать для некоторых диалогов).~ */ DO ~GiveItemCreate("bdmisc04",Player1,0,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #67362 /* ~[DEBUG] Охранный камень Бриджфорта (сюжетный предмет используемый для телепорта Бриджфорта).~ */ DO ~GiveItemCreate("bdmisc51",Player1,0,0,0)
~ GOTO 26
  IF ~~ THEN REPLY #65234 /* ~*Выход*~ */ EXIT
END
