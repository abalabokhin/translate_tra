// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOY3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOY3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17687 /* ~Oh, thank you, <SIRMAAM>! Thank you ever so much for letting me out of here! I was so frightened!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17688 /* ~I'm getting out of here!~ */
  IF ~~ THEN DO ~AddexperienceParty(2500)
EscapeArea()
~ EXIT
END
