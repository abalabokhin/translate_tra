// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JIM~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14184 /* ~Привет.~ */
  IF ~~ THEN REPLY #14185 /* ~Заткнись, Джим.~ */ GOTO 2
  IF ~~ THEN REPLY #14186 /* ~Эй.~ */ GOTO 2
  IF ~~ THEN REPLY #14189 /* ~Заткнись, Джим.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #14187 /* ~Сам заткнись.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #14188 /* ~Эй, ты.~ */
  IF ~~ THEN EXIT
END
