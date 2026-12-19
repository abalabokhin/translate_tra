// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNBARKE.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNBARKE~

IF ~  OR(2)
!Global("ohn_rws_dead","oh6300",1)
!GlobalGT("ohn_fadell_plot","oh6300",5)
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!Global("ohn_mercs_dead","oh6300",1)
Global("ohn_buy_round","locals",0)
~ THEN BEGIN 0 // from: 1.0
  SAY #93289 /* ~Yes, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #93290 /* ~Give me a drink.~ */ DO ~StartStore("ohnbarke",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("ohn_mercs_drunk","oh6300",0)
~ THEN REPLY #93291 /* ~I'd like to buy a round for everyone here.~ */ GOTO 2
  IF ~  !Global("ohn_mercs_drunk","oh6300",0)
GlobalLT("ohn_mercs_drunk","oh6300",3)
~ THEN REPLY #93291 /* ~I'd like to buy a round for everyone here.~ */ GOTO 5
  IF ~~ THEN REPLY #93292 /* ~Care to answer a few questions?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #93293 /* ~No, my <PRO_LADYLORD>. The mistress doesn't permit me to speak, except to take people's orders.~ */
  IF ~~ THEN REPLY #93294 /* ~I'll have a drink, then.~ */ GOTO 0
  IF ~~ THEN REPLY #93295 /* ~Understood. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #93296 /* ~Truly? That'll be 50 gold pieces. You're going to make a load of mercenaries very happy.~ */
  IF ~~ THEN REPLY #93297 /* ~Actually, I've changed my mind. I'll get a drink for myself instead.~ */ DO ~StartStore("ohnbarke",LastTalkedToBy(Myself))
~ EXIT
  IF ~  PartyGoldGT(49)
~ THEN REPLY #93298 /* ~Here's the gold.~ */ DO ~TakePartyGold(50)
~ GOTO 3
  IF ~~ THEN REPLY #93299 /* ~50 gold's a little too much for me, I'm afraid. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #93300 /* ~Attention, everyone! This fine gentle<PRO_MANWOMAN> has purchased a round for the bar.~ */
  IF ~~ THEN EXTERN ~OHNMERC1~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #93304 /* ~Thank you, my <PRO_LADYLORD>. A couple more rounds and they might even start to tip! They can hold their liquor, but three in a row usually does them in.~ */
  IF ~~ THEN DO ~FadeFromColor([20.0],0)
IncrementGlobal("ohn_mercs_drunk","oh6300",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #93305 /* ~Another round?~ */
  IF ~  PartyGoldGT(49)
~ THEN REPLY #93306 /* ~Yes. Here's the gold.~ */ DO ~TakePartyGold(50)
FadeFromColor([20.0],0)
IncrementGlobal("ohn_mercs_drunk","oh6300",1)
~ GOTO 6
  IF ~~ THEN REPLY #93307 /* ~I don't have quite enough. Sorry.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #93308 /* ~Your gift was most appreciated, my <PRO_LADYLORD>.~ */
  IF ~~ THEN DO ~SetGlobal("ohn_buy_round","locals",0)
~ EXIT
END

IF ~  OR(2)
GlobalGT("ohn_fadell_plot","oh6300",6)
Global("ohn_mercs_dead","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
~ THEN BEGIN 7 // from:
  SAY #93309 /* ~My <PRO_LADYLORD>! What... What is the meaning of this?~ */
  IF ~~ THEN REPLY #93310 /* ~It means you are free. Go.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #93311 /* ~I shall do so! Thank you!~ */
  IF ~~ THEN DO ~EscapeArea()
AddexperienceParty(5000)
~ EXIT
END
