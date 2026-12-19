// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMORU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMORU~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 9 7 2 even though they appear after this state */
~  RandomNum(7,1)
~ THEN BEGIN 0 // from:
  SAY #58772 /* ~Word is one of the great Houses of Ust Natha is preparing to make a bid for ascendancy. Mother Lolth will be pleased by their boldness.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 9 7 2 even though they appear after this state */
~  RandomNum(7,2)
~ THEN BEGIN 1 // from:
  SAY #58773 /* ~They say Jarlaxle, the leader of the Bregan D'aerthe mercenary band, is in Ust Natha... Unlikely, as he was recently humiliated by the matron of House Jae'llat.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  RandomNum(2,1)
GlobalGT("MATRONJOB","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #58774 /* ~Everyone is discussing how a relative stranger in the city... a refugee from Ust Natha... has gained favor within House Despana, an unheard-of occurrence.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 7 even though they appear after this state */
~  RandomNum(7,3)
~ THEN BEGIN 3 // from:
  SAY #58775 /* ~The other races near Ust Natha are becoming bold. The svirfneblin refused tribute to the matron mothers, and the illithids captured a high-ranking daughter. War seems certain.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 9 7 even though they appear after this state */
~  RandomNum(7,4)
~ THEN BEGIN 4 // from:
  SAY #58776 /* ~The garrisons in the city are almost empty... Word is, most of the drow forces have been sent to war on a neighboring race—perhaps the illithids.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 9 7 even though they appear after this state */
~  RandomNum(7,5)
~ THEN BEGIN 5 // from:
  SAY #58777 /* ~There are few soldiers on the streets. The council of matrons ordered each House to contribute the majority of their fighters and mages towards a secret operation.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 9 7 even though they appear after this state */
~  RandomNum(7,6)
~ THEN BEGIN 6 // from:
  SAY #58778 /* ~There are rumors that a sect of the drow god of slimes, Ghaunadaur, have set up a cult in Ust Natha. Mother Lolth will do everything in her power to destroy it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(3,1)
!Dead("JARLICH")
~ THEN BEGIN 7 // from:
  SAY #58779 /* ~The head of the mage tower in Ust Natha, Deirex, is allied with the House Jae'llat. The lich-wizard was once a member of the Jae'llat family itself.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 9 even though they appear after this state */
~  RandomNum(7,7)
~ THEN BEGIN 8 // from:
  SAY #58780 /* ~Word is the recent surface raid was very successful. Numerous slaves—of human and other races—were taken... even an aboleth! Lolth is pleased.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(3,1)
Dead("JARLICH")
~ THEN BEGIN 9 // from:
  SAY #58781 /* ~There has been some kind of coup within the mage tower. The lich, Deirex, has been killed. Some claim Jarlaxle is the cause.~ */
  IF ~~ THEN EXIT
END
