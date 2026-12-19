// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJEMELD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJEMELD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23048 /* ~Eh? What do you want?~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23052 /* ~I'm Jemeliah Smithson. I work for the coster. The trading coster.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #23061 /* ~Nothing. I don't have no information for you. I'm not from around here.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #23071 /* ~Yeah?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END
