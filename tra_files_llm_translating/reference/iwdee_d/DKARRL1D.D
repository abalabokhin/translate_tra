// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKARRL1D.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKARRL1D~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23014 /* ~Well met, stranger, on this damnable cold day.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23025 /* ~My name's Karrl Rider. I work for the Gallaway Trading Coster. We're stuck here till this whole barbarian business blows over.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #23027 /* ~Farewell, Karrl.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #23028 /* ~Nothing much. We just work around here. I think Rawleigh might know a bit more, though.~ */
  IF ~~ THEN REPLY #23027 /* ~Farewell, Karrl.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #23030 /* ~Welcome back. What can old Karrl do for you?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #23027 /* ~Farewell, Karrl.~ */ EXIT
END
