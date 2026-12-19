// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUFFIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUFFIE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18584 /* ~Priestess Demin~ */
  IF ~~ THEN REPLY #18585 /* ~I approve heartily of the path that has been taken so far. The good has been upheld.~ [KELDOR03] */ GOTO 1
  IF ~~ THEN REPLY #18587 /* ~Priestess Demin~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18588 /* ~You must weigh your actions carefully, my friend. The path to evil is far shorter than you might think.~ [KELDOR04] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10931 /* ~The prophecy of Sekolah

I have turned High Priestess Senityili over to the king for her treachery... although he didn't reward me for it. She was butchered, and the king bade me to continue my task.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18589 /* ~Avatar of Rillifane~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10931 /* ~The prophecy of Sekolah

I have turned High Priestess Senityili over to the king for her treachery... although he didn't reward me for it. She was butchered, and the king bade me to continue my task.~ */ EXIT
END
