// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOYBA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOYBA2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8826 /* ~Your journal is an invaluable tool. Refer to it often.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8827 /* ~My gold!~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8828 /* ~The game auto saves when you leave a party required area. If you die, check your Auto Save.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8945 /* ~Go on, I'm done talking to you.~ */
  IF ~~ THEN EXIT
END
