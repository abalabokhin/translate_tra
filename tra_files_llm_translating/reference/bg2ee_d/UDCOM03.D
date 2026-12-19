// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDCOM03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDCOM03~

IF ~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #52904 /* ~Leave me be, <MALEFEMALE>. I am here to enjoy the time my House has given me to rest... and I do not intend to spend it talking to you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #52905 /* ~Away with you, <MALEFEMALE>, unless you'd care for a dagger in your gullet.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #52906 /* ~I am here for the black mead, not for the company.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #52907 /* ~Have you tried the game with the rune and the slaves? Most amusing... if messy. You should go and give it a try while there are still slaves to spare.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #52908 /* ~If you want to speak, why don't you talk to the storytellers? I am sure they would like nothing more than to speak with you.~ */
  IF ~~ THEN EXIT
END
