// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRKID01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRKID01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #48242 /* ~Excuse me, <SIRMAAM>. I didn't mean to bump into you.~ */
  IF ~~ THEN DO ~TakePartyGold(10)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #48243 /* ~I gotta go!~ */
  IF ~~ THEN REPLY #48244 /* ~Hold it, son. Why have you taken money from me?~ */ GOTO 2
  IF ~~ THEN REPLY #48245 /* ~Thief! You shall pay for this, pickpocket!~ */ GOTO 2
  IF ~~ THEN REPLY #48246 /* ~Go if you wish. You wouldn't take my money if you didn't need it more than I do.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #48247 /* ~I'm sorry, <SIRMAAM>. I gotta do it, or he'll hit me again!~ */
  IF ~~ THEN REPLY #48248 /* ~Explain yourself, boy. Who will hit you if you don't steal my money?~ */ GOTO 5
  IF ~~ THEN REPLY #48249 /* ~What do I care? Give me back my money, and you may escape without a tanned hide!~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.2 4.0
  SAY #48250 /* ~I gotta go! I'm sorry about your money... I don't like stealing... I gotta go!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #48251 /* ~Here! Take it!~ */
  IF ~~ THEN DO ~GivePartyGold(10)~ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #48252 /* ~I can't say, <SIRMAAM>. I don't want to die! I gotta go!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
