// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GIRBA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GIRBA1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8833 /* ~I have a plan that's foolproof, Viconia, so don't you worry about anything.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8834 /* ~The cowled ones are not to be taken lightly. It's whispered how their power is boundless, and their allegiances are only with the powerful.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8835 /* ~Do not patronize me, <CHARNAME>! I don't appreciate your brusque manner or where your eyes are gazing at the moment.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9023 /* ~Come now, maybe I could pad your income just a tad, and you'd be a good lad and go get Deril? Say, 100 gold?~ */
  IF ~~ THEN EXIT
END
