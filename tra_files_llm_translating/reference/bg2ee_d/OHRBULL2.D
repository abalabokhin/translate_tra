// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBULL2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBULL2~

IF ~~ THEN BEGIN 0 // from:
  SAY #80812 /* ~The temple's for those who've passed the tests. Not weaklings whose faith in the Twofold faltered at the first challenge.~ */
  IF ~~ THEN REPLY #80813 /* ~Forgive me, master. I was just about to leave.~ */ EXTERN ~OHRBULL1~ 4
  IF ~~ THEN REPLY #80814 /* ~In fairness to my faith, it was a pretty rigorous challenge.~ */ EXTERN ~OHRBULL1~ 1
  IF ~~ THEN REPLY #80815 /* ~Your faith in your false goddess, it will not save you from me, monk, no matter how strong you believe it to be.~ */ EXTERN ~OHRBULL1~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80823 /* ~It'll take more than apologies to satisfy the Twofold!~ */
  IF ~~ THEN DO ~ActionOverride("OHRBULL1",Enemy())
Enemy()
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
~ EXIT
END
