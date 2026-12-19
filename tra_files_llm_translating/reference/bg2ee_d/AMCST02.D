// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCST02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCST02~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #67132 /* ~Begone! We get little enough rest allowed us as it is!~ */
  IF ~OR(2)
Dead("amcst03")
!See("amcst03")~ THEN EXIT
  IF ~!Dead("amcst03")
See("amcst03")~ THEN EXTERN ~AMCST03~ 7
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #67133 /* ~You're one of the strangers just come to town, aren't you? Well, we're not allowed to discuss our business with you folk, so begone.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #67134 /* ~I'm drinking my ale. Go drink yours, stranger.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #67135 /* ~If it's merc work you're looking for, go talk to the monks. Otherwise, leave me alone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #73784 /* ~Uhhh... oh. Er, sorry, my <LADYLORD>. Pardon my rudeness...~ */
  IF ~~ THEN EXIT
END
