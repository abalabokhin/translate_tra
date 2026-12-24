// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSAC02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSAC02~

IF ~~ THEN BEGIN 0 // from:
  SAY #50216 /* ~Нет! Нет! Отпустите меня! Отпустите меня, пожалуйста, ПОЖАЛУЙСТА!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
Global("BDSDD350_TALK","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #69657 /* ~Кто—кто ты?~ */
  IF ~~ THEN REPLY #69662 /* ~<CHARNAME>, герой Врат Балдура.~ */ GOTO 2
  IF ~~ THEN REPLY #69663 /* ~Я не лошадь на ярмарке. Долго ты собираешься пялиться на меня или всё же уберёшься из этого проклятого места?~ */ GOTO 3
  IF ~~ THEN REPLY #69664 /* ~Ты тратишь время, задавая глупые вопросы. Давай уже уходи отсюда, пока я не пеердумал и не задушил тебя собственными руками.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #69658 /* ~О, благословляю вас, милорд! Клянусь честью, люди узнают о ваших благородных делах сегодня же.~ */
  IF ~~ THEN DO ~ReputationInc(1)
IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2
  SAY #69659 /* ~...в пекло всё, я ухожу отсюда.~ */
  IF ~~ THEN DO ~IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
Global("BDSDD350_TALK","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #69660 /* ~Спасибо, что спасли меня.~ */
  IF ~~ THEN DO ~IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
~ THEN BEGIN 5 // from:
  SAY #69661 /* ~Прими мою благодарность, <PRO_SIRMAAM>. Пусть Владыка Утра благословит и поддержит тебя.~ */
  IF ~~ THEN DO ~EscapeAreaObject("TranBD5100")
~ EXIT
END
