// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LEONA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LEONA~

IF ~~ THEN BEGIN 0 // from:
  SAY #9223 /* ~Not when the priests are there to hear it.~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 17
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9225 /* ~Mother, can we go now?~ */
  IF ~~ THEN EXTERN ~MARIA~ 0
END

IF ~Global("KeldornEstate","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #30263 /* ~Mama? MAMA, THIEVES! AIIIIEEE!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("LadyMaria","GLOBAL",0)
GlobalLT("LadyMaria","GLOBAL",4)
OR(2)
!InParty("Keldorn")
!See("Keldorn")
~ THEN BEGIN 3 // from:
  SAY #30264 /* ~*sob* Go away!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("LadyMaria","GLOBAL",0)
GlobalLT("LadyMaria","GLOBAL",3)
InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN BEGIN 4 // from:
  SAY #30266 /* ~Daddy, how could you do this?! I hate you!~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 76
END

IF ~Global("LadyMaria","GLOBAL",3)
InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
~ THEN BEGIN 5 // from:
  SAY #30268 /* ~Daddy, how could you do this to Mommy?! I hate you!~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 77
END

IF ~Global("LadyMaria","GLOBAL",4)
~ THEN BEGIN 6 // from:
  SAY #30271 /* ~*sob* Go away! *sob* I don't want to talk to anybody... especially Daddy!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("LadyMaria","GLOBAL",4)
~ THEN BEGIN 7 // from:
  SAY #30274 /* ~Hello!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("LadyMaria","GLOBAL",0)
Dead("Keldorn")
~ THEN BEGIN 8 // from:
  SAY #30280 /* ~*sob* Go away! *sob* You killed my daddy!~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Keldorn")
See("Keldorn")
Global("LadyMaria","GLOBAL",0)~ THEN BEGIN 9 // from:
  SAY #36943 /* ~Hello, Father. Are you... are you coming home for a while?~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 79
END

IF ~~ THEN BEGIN 10 // from:
  SAY #36945 /* ~Oh, all right.~ */
  IF ~~ THEN EXIT
END
