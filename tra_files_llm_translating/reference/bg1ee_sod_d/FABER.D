// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FABER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FABER~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18759 /* ~Стража! Стража! Андарссон плохо отзывается о Даваэорне... Постой! Ты ведь не из стражи... А-а-а... Стража! Стража!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
