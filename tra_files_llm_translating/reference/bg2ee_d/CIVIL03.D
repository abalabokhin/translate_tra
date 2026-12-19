// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CIVIL03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CIVIL03~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #29591 /* ~Talos's mercy! The wind blew all my forms away! Now I will have to redo them over the next three months!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #29592 /* ~Excuse me, but I have to get to my office now...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #29593 /* ~If you want to know anything about the state of your taxes or your land deeds, I am not the person to talk to, okay?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #29594 /* ~Um... I have nothing to do with raising the taxes, all right?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #29595 /* ~A crowd actually hauled a drow in here earlier... I... I think they're going to burn her! Why won't anyone do something?!~ */
  IF ~~ THEN EXIT
END
