// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SURLY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SURLY~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #24431 /* ~Another idiot halfling? Gorf knows how to pick 'em. Beat it, twerp. Surly ain't here to answer your stupid questions.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 49
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24441 /* ~Fine, fine. I don't give an elf's arse. Check with his girl, Bunkin. She's over there dressed in yellow. Maybe she'll know where he's at.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 50
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24443 /* ~Yeah, whatever. Go away. Surly's got a bad hangover.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #24460 /* ~Shut up and get in the pit.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetGlobal("GorfSurlyFight","AR0406",1)
~ EXIT
END

IF WEIGHT #0 ~NumTimesTalkedTo(0)~ THEN BEGIN 4 // from:
  SAY #15363 /* ~What is it then? Surly is in no mood for churls today. Come back tomorrow.~ */
  IF ~~ THEN REPLY #15364 /* ~What is it that you do here?~ */ GOTO 6
  IF ~~ THEN REPLY #15365 /* ~Who are you, and what is this place?~ */ GOTO 7
  IF ~~ THEN REPLY #15366 /* ~I'm in no mood for you either, moron.~ */ GOTO 8
  IF ~~ THEN REPLY #15367 /* ~Perhaps I will come back when you're in a better mood.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.3
  SAY #15368 /* ~Don't count on it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #15369 /* ~What does it look like? I'm a priest of Lathander, and this 'ere's a devotion to the bloody dawn rabbits. Are you simple or something? Get out of my face.~ */
  IF ~~ THEN REPLY #15372 /* ~Well, you're obviously joking. Tell me who you are, then.~ */ GOTO 7
  IF ~~ THEN REPLY #15373 /* ~Excuse me, you have no call to be so rude. I'm only asking a simple question.~ */ GOTO 10
  IF ~~ THEN REPLY #15374 /* ~I'm not simple. And you are about half a second away from a well-deserved skewering, you arrogant troll.~ */ GOTO 8
  IF ~~ THEN REPLY #15375 /* ~Fine, I'm going.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 4.1 6.0 14.0
  SAY #15370 /* ~I'm Surly, and I manage the pit. No one else. Now beat it 'fore I kick your arse outta here.~ */
  IF ~~ THEN REPLY #15378 /* ~The pit? You mean that this is some sort of fighting contest? This can't be legal.~ */ GOTO 11
  IF ~~ THEN REPLY #15379 /* ~I grow weary of your tongue, Surly. I am only trying to be polite here.~ */ GOTO 10
  IF ~~ THEN REPLY #15380 /* ~Listen, you greasy warthog. Keep on addressing me in that tone and I'll have your tongue.~ */ GOTO 8
  IF ~~ THEN REPLY #15381 /* ~Never mind, I'm leaving.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 4.2 6.2 7.2 14.1
  SAY #15371 /* ~Fine, fine. So are you going to sponsor a match or what? Cough it up, half-wise.~ */
  IF ~~ THEN REPLY #15383 /* ~Errrr, sponsor a match? What are you talking about?~ */ GOTO 12
  IF ~~ THEN REPLY #15384 /* ~How much is it, and what's involved?~ */ GOTO 13
  IF ~PartyGoldGT(9)~ THEN REPLY #15385 /* ~Certainly. Take what you need.~ */ DO ~ClearAllActions()
TakePartyGold(10)
SetGlobal("SurlyFight","AR0406",1)
~ EXIT
  IF ~~ THEN REPLY #15386 /* ~No, I'm not going to sponsor anything. I'm looking for answers.~ */ GOTO 10
  IF ~~ THEN REPLY #15387 /* ~I'm not interested. Goodbye.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.3 7.3 8.4 13.2
  SAY #15376 /* ~Well, don't wait for Surly to burst into tears or nothin'. Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.1 7.1 8.3 13.1
  SAY #15377 /* ~That's because you're brain-addled. Surly isn't here to be pestered. Take a hike.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.0
  SAY #15382 /* ~You fight, it's in the pit. Or gamble on a match. Buy a dog, it fights one o' mine. If yours wins, double yer coin. If it loses, I get yer bet. That's a match, see?~ */
  IF ~~ THEN REPLY #16956 /* ~Well, I've got nobody to fight. How much do these matches cost?~ */ GOTO 13
  IF ~~ THEN REPLY #16957 /* ~That sounds horrid! Why would you do such a thing?~ */ GOTO 18
  IF ~~ THEN REPLY #16958 /* ~Oh. Well, I'm not interested. Excuse me.~ */ GOTO 19
END

IF ~~ THEN BEGIN 12 // from: 8.0
  SAY #15388 /* ~Listen here, pal. I've got better things to do than breathe yer air. Take a hike, will ya?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.1 11.0 14.2
  SAY #15389 /* ~It's 10 gold. You gets a dog. Yours fights one o' mine. You win, ye double yer money. You lose, you lose yer money. Now, cough it up or get lost.~ */
  IF ~PartyGoldGT(9)~ THEN REPLY #15394 /* ~All right, here you go. This had better be good.~ */ DO ~TakePartyGold(10)~ GOTO 17
  IF ~~ THEN REPLY #15395 /* ~I'm not interested in sponsoring anything. I'm looking for answers.~ */ GOTO 10
  IF ~~ THEN REPLY #15396 /* ~Never mind. Another time, perhaps.~ */ GOTO 9
END

IF WEIGHT #3 /* Triggers after states #: 21 20 even though they appear after this state */
~True()
~ THEN BEGIN 14 // from:
  SAY #15397 /* ~Bah! Are you back again? What do you want now?~ */
  IF ~~ THEN REPLY #15398 /* ~I want to know who you are and what this place is.~ */ GOTO 7
  IF ~~ THEN REPLY #15399 /* ~Don't be short with me, you ill-mannered bugbear.~ */ GOTO 8
  IF ~~ THEN REPLY #15400 /* ~I want to sponsor a match. How much is it again?~ */ GOTO 13
  IF ~~ THEN REPLY #15402 /* ~Never mind.~ */ GOTO 19
END

IF ~~ THEN BEGIN 15 // from:
  SAY #16394 /* ~What?! What is it?!~ */
  IF ~~ THEN EXTERN ~RUFFIAN~ 8
END

IF ~~ THEN BEGIN 16 // from:
  SAY #16395 /* ~Bah! There's no need to yell so loud, idgit! Fine, fine, I'll have th' bleedin' pit set up for ye... once I sees your gold, that is.~ */
  IF ~~ THEN EXTERN ~RUFFIAN~ 9
END

IF ~~ THEN BEGIN 17 // from: 13.0
  SAY #16953 /* ~I'll go an' round up the beastie. Once I bring 'em back, you can get in the pit and watch the fight. Wait here.~ */
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")~ THEN DO ~ClearAllActions()
SetGlobal("SurlyFight","AR0406",1)
~ EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 331
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 84
END

IF ~~ THEN BEGIN 18 // from: 11.1
  SAY #16959 /* ~I ain't got no time for tree-huggin' pansies wettin' their sheets over a legitimate enterprise. Now get lost.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.2 14.3
  SAY #16960 /* ~Get lost, then, and don't bother Surly with yer problems.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("SurlyFight","AR0406",3)
~ THEN BEGIN 20 // from:
  SAY #16950 /* ~By Helm's arse... your sickly little fleabag actually won. Take yer bloody winnings and begone, then.~ */
  IF ~~ THEN DO ~GiveGoldForce(20)
SetGlobal("SurlyFight","AR0406",0)
~ EXIT
END

IF WEIGHT #2 ~Global("SurlyFight","AR0406",2)
~ THEN BEGIN 21 // from:
  SAY #16952 /* ~You lose, pansy. Get outta my face.~ */
  IF ~~ THEN DO ~SetGlobal("SurlyFight","AR0406",0)
~ EXIT
END
