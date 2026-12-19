// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAILNED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAILNED~

IF ~True()
~ THEN BEGIN 0 // from: 1.0
  SAY #19634 /* ~Ach, so ye're the one who's gone and saved th' bloody circus, eh? Now me boy's yellin' twice as hard to go!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19635 /* ~Huh, so ye're the one who's gone an' saved the circus, aye? I coulda done it, I thinks.~ */
  IF ~~ THEN REPLY #19655 /* ~You saved 'at circus, didn't ye? Ye're plain gold, you is!~ */ GOTO 0
  IF ~~ THEN REPLY #19656 /* ~Ye have done what ye have done, there is no denying... The reasons for which are thine, and I trust they are valid—if ye believe them to be. This is my question, Jaheira: Did you do the right thing?~ [TERMIN08] */ EXIT
END
