// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMARCH01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMARCH01~

IF ~Global("ArcherTalk","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #66745 /* ~Talk to the captain if you want to hire our services. We're expensive, but we're worth it.~ */
  IF ~~ THEN DO ~SetGlobal("ArcherTalk","GLOBAL",1)~ EXIT
END

IF ~Global("ArcherTalk","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #66746 /* ~Watch me shoot the next target's eye out.~ */
  IF ~~ THEN DO ~SetGlobal("ArcherTalk","GLOBAL",2)~ EXIT
END

IF ~Global("ArcherTalk","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #66747 /* ~The captain says I'm the best archer he's seen in years.~ */
  IF ~~ THEN DO ~SetGlobal("ArcherTalk","GLOBAL",3)~ EXIT
END

IF ~Global("ArcherTalk","GLOBAL",3)~ THEN BEGIN 3 // from:
  SAY #66748 /* ~Don't disturb my concentration—I need to focus on the target.~ */
  IF ~~ THEN DO ~SetGlobal("ArcherTalk","GLOBAL",0)~ EXIT
END
