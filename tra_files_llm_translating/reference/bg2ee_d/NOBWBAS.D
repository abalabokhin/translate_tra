// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBWBAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBWBAS~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #9852 /* ~Calm down, Jaheira. This isn't making any sense.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #9853 /* ~Are you asking for my forgiveness?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #9854 /* ~You are doing a fine job of tormenting yourself. Why ask me to help?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #9855 /* ~Don't fluster yourself with lurid daydreams, <CHARNAME>. ~ */
  IF ~~ THEN EXIT
END
