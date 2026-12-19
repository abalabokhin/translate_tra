// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GIRL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GIRL1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17689 /* ~Eeeeek! Who are you? You aren't here to hurt me too, are you?~ */
  IF ~~ THEN REPLY #17690 /* ~No, child. I am here to let you free. Quickly, now.~ */ GOTO 1
  IF ~~ THEN REPLY #17691 /* ~Don't be daft, girl. You're free, so get moving!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #17692 /* ~Oh... oh! *sob* I'm free? Oh, thank you, <SIRMAAM>, thank you!~ */
  IF ~~ THEN DO ~AddexperienceParty(2500)
EscapeArea()
~ EXIT
END
