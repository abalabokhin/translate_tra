// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDALVIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDALVIN~

IF ~~ THEN BEGIN 0 // from:
  SAY #52236 /* ~Хватит с тебя!~ */
  IF ~~ THEN EXTERN ~BDTERREL~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52243 /* ~Он назвал твоё имя, когда мы его арестовали, а так был бы сейчас в кандалах.~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 147
END

IF ~~ THEN BEGIN 2 // from:
  SAY #52245 /* ~Он схватил дозорную Халасан, эм, за зад. Она сломала ему нос.~ */
  IF ~~ THEN EXTERN ~BDTERREL~ 2
END
