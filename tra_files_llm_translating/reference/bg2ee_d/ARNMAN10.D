// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNMAN10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNMAN10~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39146 /* ~Ha! You never could find your target in the shadows, Krin! Not with a bonfire and an automatic crossbow!~ */
  IF ~~ THEN EXTERN ~ARNMAN11~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #39149 /* ~Don't make me laugh, Krin. I practically snuck up behind you twice in there and breathed on your ear.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([3692.1740])
EscapeArea()
~ EXIT
END
