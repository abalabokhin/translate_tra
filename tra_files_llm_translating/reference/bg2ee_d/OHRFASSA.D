// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRFASSA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRFASSA~

IF ~~ THEN BEGIN 0 // from:
  SAY #84858 /* ~He'd have fallen already were it not for that meddler, <CHARNAME>—<PRO_HESHE> is proving nearly as great a thorn in our side as Bashir.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84859 /* ~Nearly as troublesome as Rasaad? You honor me, madam.~ */ EXTERN ~RASAA25J~ 235
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84859 /* ~Nearly as troublesome as Rasaad? You honor me, madam.~ */ EXTERN ~OHRDANYS~ 3
  IF ~~ THEN REPLY #84860 /* ~My ears are burning. Is someone in here talking about me?~ */ EXTERN ~OHRMASSA~ 0
  IF ~~ THEN REPLY #84861 /* ~A thorn in your side is far more desirable than a boot through your skull, assassin. Allow me to demonstrate.~ */ EXTERN ~OHRMASSA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84863 /* ~<CHARNAME>!~ */
  IF ~~ THEN EXTERN ~OHRDANYS~ 2
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 234
END
