// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFARRL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFARRL~

IF ~  AreaCheck("bd7100")
~ THEN BEGIN 0 // from:
  SAY #50564 /* ~Что тебе надо?~ */
  IF ~  !Global("BD_SDD225","GLOBAL",4)
~ THEN REPLY #50565 /* ~Мне нужно поговорить с тобой.~ */ GOTO 1
  IF ~  Global("BD_SDD225","GLOBAL",4)
~ THEN REPLY #50565 /* ~Мне нужно поговорить с тобой.~ */ GOTO 2
  IF ~~ THEN REPLY #50545 /* ~Ничего в данный момент.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #50566 /* ~Я занят. Поговори с Кавой или Рендом, если тебе что-то нужно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #57005 /* ~Мне не о чем говорить с такими слабаками, вроде тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
~ THEN BEGIN 3 // from:
  SAY #50564 /* ~Что тебе надо?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #50615 /* ~Мы бы ушли с полными мешками золота, если бы шарик не остановился на чёрном...~ */
  IF ~~ THEN EXTERN ~BDKAVA~ 19
  IF ~  !IsValidForPartyDialogue("VOGHILN")
IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 55
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 9
END
