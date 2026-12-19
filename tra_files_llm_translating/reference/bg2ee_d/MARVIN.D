// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MARVIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MARVIN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18595 /* ~The spirit is willing, my friend... ah... but this old and battered body demands rest.~ [KELDOR08] */
  IF ~~ THEN REPLY #18596 /* ~I am not one to complain, but surely I can be of some greater use here?~ [KELDOR09] */ GOTO 1
  IF ~~ THEN REPLY #18600 /* ~~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18597 /* ~Good is on our side this day!~ [KELDOR10] */
  IF ~~ THEN REPLY #18602 /* ~~ [KELDOR13] */ GOTO 2
  IF ~~ THEN REPLY #18603 /* ~~ [KELDOR14] */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18598 /* ~By Torm, I shall strike you down!~ [KELDOR11] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10931 /* ~The prophecy of Sekolah

I have turned High Priestess Senityili over to the king for her treachery... although he didn't reward me for it. She was butchered, and the king bade me to continue my task.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #18599 /* ~For right and honor!~ [KELDOR12] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
