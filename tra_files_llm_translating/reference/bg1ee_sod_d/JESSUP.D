// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JESSUP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JESSUP~

IF ~~ THEN BEGIN 0 // from:
  SAY #19984 /* ~Конечно, было.~ */
  IF ~~ THEN EXTERN ~WILLIA~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #19992 /* ~Это уж точно, я думал, что помру от смеха.~ */
  IF ~~ THEN EXTERN ~WILLIA~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #19997 /* ~Еще бы. Ужасно испугались.~ */
  IF ~~ THEN EXTERN ~WILLIA~ 8
END

IF ~~ THEN BEGIN 3 // from:
  SAY #20002 /* ~Конечно. И как всегда в чём мать родила.~ */
  IF ~~ THEN EXTERN ~WILLIA~ 10
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #20004 /* ~О, привет тебе, дитя. Надеюсь, ты держишься подальше от неприятностей? Ну да, конечно же. А теперь беги, поиграй со своими друзьями.~ */
  IF ~~ THEN EXIT
END
