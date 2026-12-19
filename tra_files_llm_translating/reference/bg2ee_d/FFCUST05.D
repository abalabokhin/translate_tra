// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCUST05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCUST05~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #6 /* Triggers after states #: 8 7 6 5 2 1 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #25650 /* ~I do so adore this tavern... it is the only place I have been able to locate a single glass of Damaran white!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("MurdersSolved","GLOBAL",0)
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #25651 /* ~This part of the city is so unsafe at night... it makes my flesh crawl to think of the murders here!~ */
  IF ~~ THEN DO ~SetGlobal("knowsmurders","GLOBAL",1)~ EXIT
END

IF WEIGHT #1 ~Global("MurdersSolved","GLOBAL",1)
RandomNum(3,1)
~ THEN BEGIN 2 // from:
  SAY #25652 /* ~I hear the murders have been solved. It is such a wonderful relief to not have to spend so much coin on extra guards!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 8 7 6 5 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 3 // from:
  SAY #25653 /* ~The halflings do tend to get a bit underfoot here, don't they? I actually tripped over that serving wench yesterday.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 8 7 6 5 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #25654 /* ~I understand the plays downstairs are quite terrible.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("IKFFCustomer5Valygar","GLOBAL",0)
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25655 /* ~Oh... you... you are that Corthala man, are you not? The one with the... er... mansion down the way?~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer5Valygar","GLOBAL",1)
~ EXTERN ~VALYGARJ~ 17
END

IF WEIGHT #3 ~Global("IKFFCustomer5Anomen","GLOBAL",0)
InParty("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 6 // from:
  SAY #25658 /* ~Ah, Anomen Delryn, is it not? I have not seen your father in ages! How fares Lord Cor, then?~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer5Anomen","GLOBAL",1)
~ EXTERN ~ANOMENJ~ 136
END

IF WEIGHT #4 ~Global("IKFFCustomer5Nalia","GLOBAL",0)
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48827 /* ~Ahhh, if it isn't the sweet Nalia de'Arnise! It is so good to see you within the city, my dear! Is Delcia with you? I'd SO love to talk with her!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer5Nalia","GLOBAL",1)~ EXTERN ~NALIAJ~ 242
END

IF WEIGHT #5 ~Global("IKFFCustomer5Keldorn","GLOBAL",0)
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 8 // from:
  SAY #48828 /* ~Sir Keldorn, is that you? How wonderful to see you! How are your two sweet girls...? Fine, I hope?~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer5Keldorn","GLOBAL",1)~ EXTERN ~KELDORJ~ 122
END
