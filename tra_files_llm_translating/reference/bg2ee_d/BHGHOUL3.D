// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGHOUL3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGHOUL3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23290 /* ~What isss thisss? What isss thisss? Living onesss? Here? I mussst tell the mayor!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([874.1108])
EscapeAreaMove("AR0206",1036,695,4)
~ EXIT
END
