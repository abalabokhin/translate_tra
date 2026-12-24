// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERCHG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERCHG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 4 6 5 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 0 // from:
  SAY #7703 /* ~Приветствую, <SIRMAAM>. Надеюсь, ваше пребывание в Лиге Торговцев было плодотворно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 6 5 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #7704 /* ~Приветствую, <SIRMAAM>. Если я не слишком забегаю вперед, могу ли я кое-что вам предложить?~ */
  IF ~  !Global("HelpBrandilar","GLOBAL",3)
~ THEN REPLY #7708 /* ~Конечно, продолжай.~ */ GOTO 3
  IF ~~ THEN REPLY #7709 /* ~Заткнись, страж!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #7705 /* ~Да, <SIRMAAM>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #7706 /* ~Если моя догадка верна, вы здесь, чтобы выяснить, что происходит с Зорлом и Ирлентри. Полагаю, вам следует связаться с моим начальником Брандиларом. Он мог бы вам помочь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~  Global("ZorlDopple","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #7707 /* ~Здесь не на что смотреть, <SIRMAAM>!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7710 /* ~На твоем месте, <GIRLBOY>, я бы поговорил с Брандиларом.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("Captured","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #9163 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
