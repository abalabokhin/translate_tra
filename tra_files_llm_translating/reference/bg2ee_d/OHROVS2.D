// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHROVS2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHROVS2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82671 /* ~What is this?~ */
  IF ~~ THEN DO ~SetGlobalTimer("ohr_sound_alarm","locals",3)
SetGlobal("ohr_overseer_plot","locals",1)
Enemy()
~ EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
Global("ohr_overseer_plot","locals",1)
~ THEN BEGIN 1 // from:
  SAY #82673 /* ~We're under attack! The Dark Moon is under attack!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_overseer_plot","locals",2)
~ EXIT
  IF ~  Global("ohr_cuddy_plot","global",3)
~ THEN DO ~SetGlobal("ohr_overseer_plot","locals",2)
~ EXTERN ~OHRCUDDY~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84784 /* ~Die, infidel!~ */
  IF ~~ THEN EXIT
END
