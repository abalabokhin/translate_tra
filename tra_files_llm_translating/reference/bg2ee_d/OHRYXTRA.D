// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRYXTRA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRYXTRA~

IF ~~ THEN BEGIN 0 // from:
  SAY #83131 /* ~As you wish, master.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",16)
Global("OHR_CUT","OH4230",1)
~ THEN BEGIN 1 // from:
  SAY #83134 /* ~In Shar's name, perish!~ */
  IF ~~ THEN DO ~ActionOverride("OHRALOR",Enemy())
Enemy()
DestroyItem("MINHP1")
SetGlobal("OHR_CUT","OH4230",2)
Wait(1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #15278 /* ~I'll not listen to your babblings, fool. Begone.~ */
  IF ~~ THEN EXIT
END
