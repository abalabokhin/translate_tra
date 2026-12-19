// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKD2~

IF ~~ THEN BEGIN 0 // from:
  SAY #3283 /* ~No, he is my hamster. You talk in circles, Cernd, but that's okay. Boo runs in them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3284 /* ~Oh... of course, <CHARNAME>. I didn't mean to bother you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8970 /* ~Well, you sure sound like his other guests. He doesn't like to be disturbed, but I will tell him you are here. Maybe you are just late for the party, or whatever. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8971 /* ~Good man, good man, you go now and get him.~ */
  IF ~~ THEN EXIT
END
