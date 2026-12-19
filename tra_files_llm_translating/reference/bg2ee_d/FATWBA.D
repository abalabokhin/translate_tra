// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FATWBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FATWBA~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #13989 /* ~Good business, <SIRMAAM>. I don't recognize you. Are you new to the city?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #13990 /* ~Yes, I am.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 2 // from:
  SAY #13991 /* ~No, I have been here for some time.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #13992 /* ~I have no time to speak with you.~ */
  IF ~~ THEN DO ~~ EXIT
END
