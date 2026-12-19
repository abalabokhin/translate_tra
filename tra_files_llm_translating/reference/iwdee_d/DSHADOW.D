// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSHADOW.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSHADOW~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18883 /* ~She is dead and the curse has been lifted. We are free! We thank you...~ */
  IF ~~ THEN REPLY #18884 /* ~What curse?~ */ GOTO 2
  IF ~~ THEN REPLY #18885 /* ~You are welcome. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #18886 /* ~Again we thank you... Farewell.~ */
  IF ~~ THEN REPLY #16971 /* ~You are welcome. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #18888 /* ~She cursed the vale and bid us to rise. We could not deny her... The calling... It was too strong.~ */
  IF ~~ THEN REPLY #18889 /* ~What calling are you talking about?~ */ GOTO 3
  IF ~~ THEN REPLY #18890 /* ~I see. I must leave now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18891 /* ~I do not know... I cannot explain. We could not resist the calling... I must leave now. The land of the dead calls me home... Farewell.~ */
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END
