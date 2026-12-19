// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMAJIRA.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMAJIRA~

IF ~RandomNum(3,1)
!Dead("balth")~ THEN BEGIN 0 // from:
  SAY #71664 /* ~This is not your home, stranger. Get out.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
!Dead("balth")~ THEN BEGIN 1 // from:
  SAY #71665 /* ~Be on your way, whoever you are.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
!Dead("balth")~ THEN BEGIN 2 // from:
  SAY #71666 /* ~Ignore my husband. He is too friendly with strangers at times. There is nothing for you here.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("balth")~ THEN BEGIN 3 // from:
  SAY #73971 /* ~You have killed the head of the monastery. We are grateful to you, stranger.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
