// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHR21.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHR21~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82094 /* ~We bring you a message from Mount Deepstone, Rasaad yn Bashir!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 4
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICON25J~ 47
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82098 /* ~Not if you stand by the heretic, you aren't.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82099 /* ~You stand beside a Selûnite, woman. You're not one of us.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #82100 /* ~No true servant of Shar would stand next to Rasaad yn Bashir.~ */
  IF ~~ THEN EXIT
END
