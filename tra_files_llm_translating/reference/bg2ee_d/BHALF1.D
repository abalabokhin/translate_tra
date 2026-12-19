// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHALF1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHALF1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 7 5 even though they appear after this state */
~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #26264 /* ~There be a seagull about... an' I've gots meself a sling bullet with 'is name on it!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 5 even though they appear after this state */
~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #26265 /* ~Yes, I hunt seagulls. They be the vermin of the seas, they are, and I have entered courageous battle with hundreds. Hundreds, I tells ye!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 7 5 even though they appear after this state */
~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #26266 /* ~Have ye ever looked a seagull in the eye, eh? There be evil there... pure evil. An' I means to hunt them all... all of 'em!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 5 even though they appear after this state */
~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #26267 /* ~ 'Tis the gods that have blighted us with these infernal seagulls! YOU HEAR ME, GODS?! I SPIT UPON YOU FOR YOUR CURSED SEAGULLS! PTEWWW!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 5 even though they appear after this state */
~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #26268 /* ~Ye haven't seen a seagull about, have ye? I be Stivan the Seagull Hunter, mighty and famous. Er... care to buys a feather? I haves plenty, I does.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("InteractAerie","LOCALS",0)
InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #26269 /* ~Seagulls be the most vicious and demonic of the birds, they are! Stivan shall kill them all one day and saves us all!~ */
  IF ~~ THEN DO ~SetGlobal("InteractAerie","LOCALS",1)
~ EXTERN ~AERIEJ~ 32
END

IF ~~ THEN BEGIN 6 // from:
  SAY #26273 /* ~Wrong! The demons have carried off three of my brothers, they have... They are a plague upon us sent by the gods! AND I SPIT UPON YOU, GODS! PTEWW! AND AGAIN! PTEWW!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("InteractMinsc","LOCALS",0)
InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 7 // from:
  SAY #26275 /* ~You there! Come and join Stivan in his holy crusade against the evil seagulls! We must DESTROY THEM ALL! Bwahahahah!~ */
  IF ~~ THEN DO ~SetGlobal("InteractMinsc","LOCALS",1)
~ EXTERN ~MINSCJ~ 53
END
