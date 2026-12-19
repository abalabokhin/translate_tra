// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLAVERM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLAVERM~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #21944 /* ~By the gods! Haven't we paid off enough of the council to not have you idiot Amnian soldiers barge in here every time you feel like filling your arrest quotas?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21945 /* ~Hold! You're not soldiers of Amn... This changes things. Destroy these fools, men! Captain Haegan shall give a pearl to the one who makes the first kill!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
