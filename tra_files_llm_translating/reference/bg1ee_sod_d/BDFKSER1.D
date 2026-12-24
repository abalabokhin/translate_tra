// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFKSER1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFKSER1~

IF ~~ THEN BEGIN 0 // from:
  SAY #64512 /* ~Убить её.~ [BD64512] */
  IF ~~ THEN DO ~StartMusic(COMBAT_NORMAL,FORCE)
ChangeStat("bdgass4",MAXHITPOINTS,5,SET)
ActionOverride("imoen",ForceSpell("bdgass4",WIZARD_MAGIC_MISSILE))
~ EXIT
END

IF ~  GlobalLT("bd_001_plot","bd0100",2)
False()
~ THEN BEGIN 1 // from:
  SAY #34105 /* ~Просим прощения, <PRO_SIRMAAM>. Мы пришли убраться в вашей комнате.~ */
  IF ~~ THEN REPLY #60714 /* ~Конечно. Продолжай работать, мы уходим. Просим прощения.~ */ DO ~SetGlobal("bd_001_plot","bd0100",2)
~ EXTERN ~BDIMOEN~ 65
  IF ~~ THEN REPLY #34106 /* ~Могли бы и постучать.~ */ DO ~SetGlobal("bd_001_plot","bd0100",2)
~ GOTO 2
  IF ~  CheckStatGT(Player1,11,INT)
~ THEN REPLY #34107 /* ~Неужели требуется три человека, чтобы убраться в одной комнате? В такое время? Который час, вообще?~ */ DO ~SetGlobal("bd_001_plot","bd0100",2)
~ GOTO 3
  IF ~~ THEN REPLY #34109 /* ~Сейчас середина ночи. Вы хотите убраться в моей комнате сейчас?~ */ DO ~SetGlobal("bd_001_plot","bd0100",2)
~ EXTERN ~BDIMOEN~ 65
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #34110 /* ~Прошу прощения, <PRO_SIRMAAM>. Я думал, что в комнате пусто. Во всяком случае, пустее, чем сейчас. Ах, ладно.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.0
  SAY #34111 /* ~Сейчас!~ */
  IF ~~ THEN DO ~StartMusic(COMBAT_NORMAL,FORCE)
StartCutSceneMode()
StartCutSceneEx("bdcut02",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #64596 /* ~Еще охранник! Выруби её, быстро!~ */
  IF ~~ THEN DO ~SetGlobal("bd_001_plot","bd0103",4)
ActionOverride("bdschael",Attack(NearestEnemyOf(Player1)))
AttackOneRound("bdschael")
~ EXIT
END
