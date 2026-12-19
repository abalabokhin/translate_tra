// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MCOOK5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MCOOK5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7634 /* ~We will make our way there now.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7635 /* ~I will lead us there when I am ready to.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #7636 /* ~Then enough talk. Go! Travel onwards, for my patience is at an end.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7637 /* ~Nay, you WILL lead us now. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9183 /* ~Haer'Dalis~ */
  IF ~~ THEN EXIT
END
