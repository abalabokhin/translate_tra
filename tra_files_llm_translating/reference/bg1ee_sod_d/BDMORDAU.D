// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMORDAU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMORDAU~

IF ~~ THEN BEGIN 0 // from:
  SAY #60355 /* ~Время пришло! Обрушим же всю нашу мощь на врагов Побережья Меча!~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
  IF ~  Global("BD_TRAINED_GARROLD","BD3000",2)
!Dead("bdgarrol")
~ THEN EXTERN ~BDGARROL~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #60395 /* ~За Побережье Меча! Уничтожить освободителей!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #60426 /* ~Пора освободителям почувствовать всю мощь нашего гнева. Вперёд!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN EXTERN ~BDBAELOJ~ 34
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 3 // from:
  SAY #62614 /* ~Маги Побережья Меча, услышьте мои слова! Окружите себя заклинаниями и готовьтесь сниспослать ад на лакеев Каэлар!~ */
  IF ~~ THEN EXIT
END
