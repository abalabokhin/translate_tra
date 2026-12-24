// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWELL01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWELL01~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #50797 /* ~(Деревянная бадья качается на верёвке, которая привязанна к лебёдке старого колодца.)~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #50798 /* ~(Кинуть 1 золотую монету.)~ */ GOTO 1
  IF ~  PartyGoldGT(24)
~ THEN REPLY #50799 /* ~(Кинуть 25 золотых монет.)~ */ GOTO 2
  IF ~  PartyGoldGT(99)
~ THEN REPLY #50800 /* ~(Кинуть 100 золотых монет.)~ */ GOTO 3
  IF ~~ THEN REPLY #50801 /* ~(Кинуть предмет в колодец.)~ */ GOTO 4
  IF ~~ THEN REPLY #50802 /* ~(Оставить колодец в покое.)~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50803 /* ~(Деревянная бадья качается на ветру.)~ */
  IF ~~ THEN DO ~TakePartyGold(1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #50803 /* ~(Деревянная бадья качается на ветру.)~ */
  IF ~~ THEN DO ~TakePartyGold(25)
~ EXIT
  IF ~  !GlobalTimerNotExpired("BD_TIMER_BLESS","BD2000")
~ THEN DO ~TakePartyGold(25)
SetGlobalTimer("BD_TIMER_BLESS","BD2000",TWO_DAYS)
ApplySpellRES("BDBLESS",Player1)
ApplySpellRES("BDBLESS",Player2)
ApplySpellRES("BDBLESS",Player3)
ApplySpellRES("BDBLESS",Player4)
ApplySpellRES("BDBLESS",Player5)
ApplySpellRES("BDBLESS",Player6)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #50803 /* ~(Деревянная бадья качается на ветру.)~ */
  IF ~~ THEN DO ~TakePartyGold(100)
ApplySpell(Player1,CLERIC_CURE_SERIOUS_WOUNDS)
ApplySpell(Player2,CLERIC_CURE_SERIOUS_WOUNDS)
ApplySpell(Player3,CLERIC_CURE_SERIOUS_WOUNDS)
ApplySpell(Player4,CLERIC_CURE_SERIOUS_WOUNDS)
ApplySpell(Player5,CLERIC_CURE_SERIOUS_WOUNDS)
ApplySpell(Player6,CLERIC_CURE_SERIOUS_WOUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #50804 /* ~(Используя лебёдку, бадью и всё что в ней находится можно опусть в колодец.)~ */
  IF ~~ THEN DO ~SetGlobalTimer("BD_TIMER_WELL","BD2000",FIVE_ROUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #50803 /* ~(Деревянная бадья качается на ветру.)~ */
  IF ~~ THEN EXIT
END
