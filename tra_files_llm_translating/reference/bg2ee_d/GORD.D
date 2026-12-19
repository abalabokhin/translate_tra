// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORD~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18579 /* ~I've set a trap for the feet of the unwary.~ [JANJAN43] */
  IF ~~ THEN REPLY #18580 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #18581 /* ~Blackrazor +3~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18582 /* ~I must fall back and regroup!~ [KELDOR02] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10931 /* ~The prophecy of Sekolah

I have turned High Priestess Senityili over to the king for her treachery... although he didn't reward me for it. She was butchered, and the king bade me to continue my task.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18583 /* ~Minor Lightning Bolt~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
