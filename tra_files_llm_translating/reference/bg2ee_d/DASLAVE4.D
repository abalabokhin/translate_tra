// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE4~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #56890 /* ~Where's my mommy? Can I see my mommy? I miss her...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #56892 /* ~I saw my farm burn down, and now I can't find my mommy. Do you know where my mommy is?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #56894 /* ~I've never seen black elves before. You sure are pretty. Why have you brought us here, <SIRMAAM>?~ */
  IF ~~ THEN EXIT
END
