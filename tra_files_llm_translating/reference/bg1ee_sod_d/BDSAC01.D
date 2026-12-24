// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSAC01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSAC01~

IF ~~ THEN BEGIN 0 // from:
  SAY #50194 /* ~Нет! О Боги, пожалуйста! Не делай этого!~ */
  IF ~~ THEN EXTERN ~BDDM02~ 0
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 311
END

IF ~  Global("bd_sdd350_cutscene_interject","bd5300",1)
~ THEN BEGIN 1 // from:
  SAY #50209 /* ~В тенях Авернуса, я возрождаюсь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd350_cutscene_interject","bd5300",2)
~ EXTERN ~BDDM01~ 3
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN DO ~SetGlobal("bd_sdd350_cutscene_interject","bd5300",2)
~ EXTERN ~BDCORWIJ~ 312
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
Global("BDSDD350_TALK","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #69657 /* ~Кто—кто ты?~ */
  IF ~~ THEN REPLY #69662 /* ~<CHARNAME>, герой Врат Балдура.~ */ GOTO 3
  IF ~~ THEN REPLY #69663 /* ~Я не лошадь на ярмарке. Долго ты собираешься пялиться на меня или всё же уберёшься из этого проклятого места?~ */ GOTO 4
  IF ~~ THEN REPLY #69664 /* ~Ты тратишь время, задавая глупые вопросы. Давай уже уходи отсюда, пока я не пеердумал и не задушил тебя собственными руками.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #69658 /* ~О, благословляю вас, милорд! Клянусь честью, люди узнают о ваших благородных делах сегодня же.~ */
  IF ~~ THEN DO ~ReputationInc(1)
IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.2
  SAY #69659 /* ~...в пекло всё, я ухожу отсюда.~ */
  IF ~~ THEN DO ~IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
Global("BDSDD350_TALK","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #69660 /* ~Спасибо, что спасли меня.~ */
  IF ~~ THEN DO ~IncrementGlobal("BDSDD350_TALK","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_AREA_HOSTILE","BD5300",1)
~ THEN BEGIN 6 // from:
  SAY #69661 /* ~Прими мою благодарность, <PRO_SIRMAAM>. Пусть Владыка Утра благословит и поддержит тебя.~ */
  IF ~~ THEN DO ~EscapeAreaObject("TranBD5100")
~ EXIT
END
