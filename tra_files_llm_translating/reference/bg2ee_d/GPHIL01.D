// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GPHIL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GPHIL01~

IF ~NumTimesTalkedTo(0)
!Dead("gphil02")
!StateCheck("gphil02",STATE_SLEEPING)
!Dead("gphil03")
!StateCheck("gphil03",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #29548 /* ~I am telling you, my brother... the correct way to approach life is to accept its travails. One must bend as the willow and see the obstacles that the gods place in front of you as challenges to be overcome.~ [PHIX0101] */
  IF ~~ THEN EXTERN ~GPHIL02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29553 /* ~Strength comes through wisdom and pliance... one must be flexible to accept the things that come. Struggle only brings futility, my son.~ */
  IF ~~ THEN EXTERN ~GPHIL02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #29555 /* ~War and violence are the recourse of the weak-minded, my friend. When they occur, it is as a result of failure rather than success.~ */
  IF ~~ THEN EXTERN ~GPHIL02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #29560 /* ~I hope you know I'm only being proven correct here.~ */
  IF ~!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")~ THEN EXIT
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERDAJ~ 95
  IF ~!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 177
  IF ~!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 144
END

IF ~Dead("gphil02")
Dead("gphil03")
~ THEN BEGIN 4 // from:
  SAY #29562 /* ~Now I hope you know all that violence was completely unnecessary. You've rather invalidated my entire argument!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
