// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMTOWN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMTOWN1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #25722 /* ~Ye should watch yer step, my friend. Here in the bridge, we have a monster that lurks the evenings, tearing the flesh from yer bones!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #25723 /* ~Ye can't find a proper apothecary around here nowhere. Me wife is cryin' fer somethin' to keep the baby shushed.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #25724 /* ~Have you seen the plays they have on at th' Five Flagons? 'Tis a right strange thing, I think.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #25725 /* ~Watch yer step there... ach, 'tis too late. Can't blame the horse neither, aye? He's long gone, surely.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("InteractAerie","LOCALS",0)
InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #25726 /* ~A pretty lass like yerself should be wary in these parts... 'tis not safe for ones such as ye.~ */
  IF ~~ THEN DO ~SetGlobal("InteractAerie","LOCALS",1)
~ EXTERN ~AERIEJ~ 29
END

IF WEIGHT #1 ~Global("InteractCernd","LOCALS",0)
InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25728 /* ~Helm save me, but these hives burn something turrible!~ */
  IF ~~ THEN DO ~SetGlobal("InteractCernd","LOCALS",1)
~ EXTERN ~CERNDJ~ 75
END

IF WEIGHT #2 ~Global("InteractYoshimo","LOCALS",0)
See("Yoshimo")
InParty("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #48722 /* ~Helm watch me, but I was sure I just had me coin purse just a minute ago! Where could it have gone?~ */
  IF ~~ THEN DO ~SetGlobal("InteractYoshimo","LOCALS",1)~ EXTERN ~YOSHJ~ 49
END

IF WEIGHT #3 ~Global("InteractHaerDalis","LOCALS",0)
See("HaerDalis")
InParty("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48723 /* ~Aye now... you there... ye almost looks like an elf t' me, but there is something strange about you. Are ye from far away, perhaps?~ */
  IF ~~ THEN DO ~SetGlobal("InteractHaerDalis","LOCALS",1)~ EXTERN ~HAERDAJ~ 65
END
