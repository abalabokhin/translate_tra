// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CROGAM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CROGAM02~

IF ~GlobalLT("DiceManWinner","GLOBAL",100)
~ THEN BEGIN 0 // from:
  SAY #45307 /* ~ 'Ey, step up. Don't be afraid of the table, my friends. Roll your luck and see what comes. ~ */
  IF ~~ THEN REPLY #45308 /* ~What's the game?~ */ GOTO 2
  IF ~~ THEN REPLY #45309 /* ~No, thanks.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.5
  SAY #45310 /* ~You'll always be a loser if you don't play, that's my motto! Stand well back and watch a braver <MANWOMAN> play.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #45311 /* ~A roll of the dice to get higher than the house. Simple and elegant, a working man's game. 1 gold will get you 2, so bet confident and bet often.~ */
  IF ~PartyGoldGT(0)
RandomNumGT(10,0)
RandomNumLT(10,5)
~ THEN REPLY #45312 /* ~1 gold on my roll.~ */ DO ~TakePartyGold(1)
~ GOTO 5
  IF ~PartyGoldGT(0)
RandomNumGT(10,4)
RandomNumLT(10,11)
~ THEN REPLY #45313 /* ~1 gold on my roll.~ */ DO ~TakePartyGold(1)
~ GOTO 4
  IF ~PartyGoldGT(5)
RandomNumGT(10,0)
RandomNumLT(10,5)
~ THEN REPLY #45314 /* ~5 gold on my roll.~ */ DO ~TakePartyGold(5)
~ GOTO 6
  IF ~PartyGoldGT(5)
RandomNumGT(10,4)
RandomNumLT(10,11)
~ THEN REPLY #45318 /* ~5 gold on my roll.~ */ DO ~TakePartyGold(5)
~ GOTO 4
  IF ~~ THEN REPLY #45315 /* ~I can't afford to play. Spot me a few rolls?~ */ GOTO 3
  IF ~~ THEN REPLY #45316 /* ~No thanks. I changed my mind.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.4
  SAY #45317 /* ~Not a chance in all the planes. Take a walk, pauper.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.3
  SAY #45319 /* ~Hands where I can see them, everyone. Let the dice roll where they may!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #45320 /* ~Hands where I can see them, everyone. Let the dice roll where they may!~ */
  IF ~~ THEN DO ~IncrementGlobal("DiceManWinner","GLOBAL",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #45321 /* ~Hands where I can see them, everyone. Let the dice roll where they may!~ */
  IF ~~ THEN DO ~IncrementGlobal("DiceManWinner","GLOBAL",5)
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #45322 /* ~The house is high, the dice are low! No winner. Try again if you've the will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #45323 /* ~The dice are high, the house is low! 1 gold has got you 2! These dice are charmed to win for sure! ~ */
  IF ~~ THEN DO ~GiveGoldForce(2)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #45324 /* ~The dice are high! 5 has got you 10! Step up while the dice are hot!~ */
  IF ~~ THEN DO ~GiveGoldForce(10)
~ EXIT
END

IF ~GlobalGT("DiceManWinner","GLOBAL",99)
~ THEN BEGIN 10 // from:
  SAY #45325 /* ~Sorry, but you and anyone with you are off this table. You won too much. People will think the dice are weighted.~ */
  IF ~~ THEN EXIT
END
