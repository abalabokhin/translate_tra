// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSHECK3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSHECK3~

IF ~~ THEN BEGIN 0 // from:
  SAY #20833 /* ~Wot... wot does that mean? Shall we tear our own eyes out then? Don't be foolish!~ [CSHEC301] */
  IF ~~ THEN EXTERN ~CSSUPP2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20848 /* ~Wot're you doing? Are you mad?~ [CSHEC302] */
  IF ~~ THEN EXTERN ~CSSUPP2~ 2
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #10618 /* ~This is so dreadful! Will they go and pluck out their eyes? Why would anyone do such a thing? What power does this strange new god have?!~ */
  IF ~~ THEN EXIT
END
