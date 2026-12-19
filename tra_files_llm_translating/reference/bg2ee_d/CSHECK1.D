// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSHECK1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSHECK1~

IF ~~ THEN BEGIN 0 // from:
  SAY #20826 /* ~No! What you're saying cannot be true! The gods have ever protected us!~ [CSHEC101] */
  IF ~~ THEN EXTERN ~CSGAAL~ 4
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20839 /* ~Don't speak to the priest in that tone! The gods will be offended!~ [CSHEC102] */
  IF ~~ THEN EXTERN ~CSSUPP2~ 1
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #10616 /* ~I cannot believe that such blasphemy is allowed to exist and to thrive here! The city is doomed, I swear!~ */
  IF ~~ THEN EXIT
END
