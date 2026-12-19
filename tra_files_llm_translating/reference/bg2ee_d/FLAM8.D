// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAM8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAM8~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7524 /* ~Katana +1~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7525 /* ~Malakar +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9013 /* ~Hand me my child, or we shall cause such damage that the guard must ask questions despite your bribes: who you are, what you do... who your GUESTS are!~ */
  IF ~~ THEN EXIT
END
