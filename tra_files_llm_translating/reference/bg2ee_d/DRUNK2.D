// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRUNK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRUNK2~

IF ~~ THEN BEGIN 0 // from:
  SAY #15280 /* ~(Psst! Garoll, my friend? Are you sure you should be talking about such things to strangers?)~ */
  IF ~~ THEN EXTERN ~DRUNK1~ 11
END

IF ~~ THEN BEGIN 1 // from:
  SAY #15283 /* ~(Garoll! Be wary!)~ */
  IF ~~ THEN EXTERN ~DRUNK1~ 13
END

IF ~NumTimesTalkedTo(0)
!Dead("drunk1")
!StateCheck("drunk1",STATE_SLEEPING)~ THEN BEGIN 2 // from:
  SAY #15311 /* ~Eh? Excuse me, friend, I can barely see my hand in front of my face. Unless you're my wife come to round me up, I've no need to speak to you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,1)~ THEN BEGIN 3 // from:
  SAY #15312 /* ~Ahhh, go away, will you?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 4 // from:
  SAY #15314 /* ~*hic* Oooh, I hate that. *hic* *hic*~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 5 // from:
  SAY #15315 /* ~(Bleh!) Oh, well, there go your shoes. Seeker's pardon. *hic*~ */
  IF ~~ THEN EXIT
END
