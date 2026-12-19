// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG5~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #7586 /* ~No hesitation: I would kill them where they stood.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7587 /* ~That would depend on the situation. If my kin toiled for the cause of good, then an alliance would be the goal. Otherwise, they'd meet their end by my hand.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9258 /* ~William—Sir William of Thorpe... I beg of you, don't hurt him, Keldorn. If I can't have you, at least let me have something!~ */
  IF ~~ THEN EXIT
END
