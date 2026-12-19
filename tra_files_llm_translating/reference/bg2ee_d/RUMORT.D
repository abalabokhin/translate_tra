// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMORT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMORT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 9 8 3 2 even though they appear after this state */
~  RandomNum(8,1)
!Dead("TRFUED01")
!Dead("TRFUED05")
~ THEN BEGIN 0 // from:
  SAY #33970 /* ~The Lurraxols and the Alibakkars, two of the wealthiest families in Trademeet, have been at each other's throats for generations.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 4 11 10 9 8 3 2 even though they appear after this state */
~  RandomNum(4,1)
~ THEN BEGIN 1 // from:
  SAY #33971 /* ~A month ago, Lady Lilith Lurraxol convinced the Athkatlan council to sell her the sole license for fur sales in Trademeet. Lord Skarmaen Alibakkar was reportedly incensed!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  RandomNum(6,1)
!Dead("CEFALD01")
~ THEN BEGIN 2 // from:
  SAY #33972 /* ~We've had three wolf attacks in the last week, and two huge black bears thundering through the streets before that! Those druids will pay!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(8,2)
Dead("CEFALD01")
~ THEN BEGIN 3 // from:
  SAY #33973 /* ~Word has it that the Great Druid was evil. Lord Logan says everything is okay now that she's dead. I'll believe it when I see it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 11 10 9 8 even though they appear after this state */
~  RandomNum(6,2)
!Dead("TRRAK01")
~ THEN BEGIN 4 // from:
  SAY #33974 /* ~Old lady Adratha, who lives near the grove and sells potions, hasn't been heard from in some time. Probably killed by the druids' beasts.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 11 10 9 8 even though they appear after this state */
~  RandomNum(4,2)
~ THEN BEGIN 5 // from:
  SAY #33975 /* ~Lord Logan's sister, Lady Aura, is the leader of the Riatavin rebels. The council's giving him heat over this... that's why Trademeet hasn't had any help from the capital.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 11 10 9 8 even though they appear after this state */
~  RandomNum(4,3)
~ THEN BEGIN 6 // from:
  SAY #33976 /* ~The monsters of the Sythillisian army are destroying everything in their path. Everyone fears they'll march through Imnescar and Trademeet next summer.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 11 10 9 8 even though they appear after this state */
~  RandomNum(4,4)
~ THEN BEGIN 7 // from:
  SAY #58801 /* ~With Waukeen, our patron goddess of trade, gone, it's open season in the markets... corruption is everywhere!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(6,3)
Global("GENIESGONE","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #58802 /* ~For months, those genies have been buying out all our trade... and charging triple the price for everything! Word is they want something from Lord Logan...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(8,3)
Global("GENIESGONE","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #58803 /* ~It's a good thing those genies are gone. Finally, we can buy what we need without emptying our pockets. It's about time Lord Logan did something about them!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(6,4)
Global("TANNEREXPOSED","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #58804 /* ~Old Miss Hoyle lost her son during the attacks by the druids' beasts recently. She found her son with his skin eaten clean off. It was a horrible sight!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  RandomNum(8,4)
!InParty("MAZZY")
~ THEN BEGIN 11 // from:
  SAY #58805 /* ~They say Mazzy Fentan and Patrick and all their companions were lost in an adventure up by Imnesvale. It would be a tragedy if that were true.~ */
  IF ~~ THEN EXIT
END
