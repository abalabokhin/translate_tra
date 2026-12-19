// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSDG1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSDG1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82700 /* ~Lock the doors! Seal off the mountain!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_close_gate","locals",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("ohr_close_gate","locals",1)
~ EXTERN ~DORN25J~ 4
END
