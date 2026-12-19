// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CELICH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CELICH~

IF ~~ THEN BEGIN 0 // from:
  SAY #9004 /* ~Are you weak? Do you require the sitting as a baby? Prove yourself.~ */
  IF ~~ THEN EXTERN ~CEDERIL~ 11
END

IF ~Dead("CeDeril")
Global("DerilDied","AR1004",0)
~ THEN BEGIN 1 // from:
  SAY #9006 /* ~Well, he is proven weak and undeserving. I give you your lives for this knowledge. Begone; the way is unbarred. Take the mewling whelp with you as well. Sentimental weakling.~ */
  IF ~~ THEN DO ~GiveItem("MISC8T",[PC])
SetGlobal("DerilDied","AR1004",1)
ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9016 /* ~What is this delay, Deril? Do not make me chastise you for keeping us waiting. Perhaps you are not worthy?~ */
  IF ~~ THEN EXTERN ~CEDERIL~ 14
END
