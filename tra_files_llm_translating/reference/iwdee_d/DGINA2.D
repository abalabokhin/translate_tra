// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGINA2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGINA2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 19 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19440 /* ~H... hello.~ */
  IF ~~ THEN REPLY #19462 /* ~Well met... may I have the pleasure of your name?~ */ GOTO 1
  IF ~~ THEN REPLY #19463 /* ~What kind of greeting is that? Didn't your parents teach you any manners?~ */ GOTO 2
  IF ~~ THEN REPLY #19464 /* ~Dark elf scum. I should kill you for even *thinking* of speaking to me.~ */ GOTO 3
  IF ~~ THEN REPLY #19465 /* ~What happened to your eye? Did someone hit you?~ */ GOTO 4
  IF ~~ THEN REPLY #19466 /* ~Sorry to disturb you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19442 /* ~My name is Ginafae.~ */
  IF ~~ THEN REPLY #19469 /* ~Ginafae... not a big talker, are you, Ginafae?~ */ GOTO 5
  IF ~~ THEN REPLY #19470 /* ~That's a beautiful name for a beautiful woman. But... what happened to your eye, Ginafae?~ */ GOTO 4
  IF ~~ THEN REPLY #19472 /* ~A typical drow name. It doesn't surprise me.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 6.2 9.1
  SAY #19443 /* ~I... I'm sorry...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2
  SAY #19444 /* ~I... I...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.1
  SAY #19445 /* ~I... I accidentally fell... down the stairs.~ */
  IF ~  CheckStatGT(LastTalkedToBy,12,INT)
~ THEN REPLY #19473 /* ~Rrrriiight. If you say so. So, seriously, who did that to you?~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ GOTO 6
  IF ~  CheckStatLT(LastTalkedToBy,13,INT)
~ THEN REPLY #19474 /* ~Oops. You should probably be more careful.~ */ GOTO 7
  IF ~~ THEN REPLY #19479 /* ~Hmm. I should probably go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #19446 /* ~No. I don't get a chance to talk to people very much. Marketh doesn't have many visitors, and I... I can't really leave.~ */
  IF ~~ THEN REPLY #19480 /* ~How did you wind up here?~ */ GOTO 11
  IF ~~ THEN REPLY #19481 /* ~Marketh? Is he the person who hit you?~ */ GOTO 6
  IF ~~ THEN REPLY #19482 /* ~Well, I probably shouldn't upset Marketh. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.1 15.0
  SAY #19447 /* ~Please don't hurt him! It's not Marketh's fault. It's mine, really. I shouldn't have made him angry.~ */
  IF ~~ THEN REPLY #19483 /* ~How did you make him angry?~ */ GOTO 9
  IF ~~ THEN REPLY #19486 /* ~Hurt him? I'm going to smash his face in if I ever meet him.~ */ GOTO 10
  IF ~~ THEN REPLY #19487 /* ~Yeah, you shouldn't have. Drow scum make me angry whenever I realize they're alive.~ */ GOTO 2
  IF ~~ THEN REPLY #19488 /* ~I don't want to make him angry, either. So... I think I'll just leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #19448 /* ~I... I'll try.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 12.1
  SAY #19449 /* ~My... brother Malavon. He placed a series of spells on me. If I ever cross the boundaries of the palace, the first two spells will destroy my natural resistance to magic. The third spell will extinguish my life force.~ */
  IF ~  !PartyHasItem("PNull")
~ THEN REPLY #19489 /* ~If I can find some way to help you Ginafae, I will. Farewell.~ */ EXIT
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
!Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #19490 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 17
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #19525 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 18
  IF ~~ THEN REPLY #19526 /* ~Ouch. I should be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #19450 /* ~I... I spoke to him in drow. It was wrong of me.~ */
  IF ~~ THEN REPLY #19491 /* ~Well, it certainly doesn't warrant Marketh beating you. Do you want me to take care of him for you?~ */ GOTO 10
  IF ~~ THEN REPLY #19492 /* ~Yes. It was wrong. Drow is gutter speech.~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from: 6.1 9.0 12.0
  SAY #19451 /* ~No! Please, don't. Whatever he's done, you must promise me you won't hurt him.~ */
  IF ~~ THEN REPLY #19493 /* ~Okay. I promise I won't hurt him.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #19494 /* ~Sorry, I can't promise you anything.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",2)
~ GOTO 16
  IF ~~ THEN REPLY #19495 /* ~No way. He's dead. Have no doubts about it, when I find him, it's over.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",2)
~ GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 5.0 15.1
  SAY #19452 /* ~I should have seen it coming. I abused Malavon constantly while he was growing up. When Revered Brother Poquelin and his lieutenants met with my people, I slighted Marketh. I wouldn't speak to him because he was male. Instead, I spoke with Maiden Ilmadia. After long discussion, our city could find no reason to ally with Poquelin.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #19453 /* ~Unlike the rest of my people, Malavon wanted to join with the Revered Brother. I discovered this, so he abducted me and took me to Marketh for "safekeeping." They eventually found out anyway. Now Poquelin is planning some sort of assault on my former home. And I... I am left here with Marketh.~ */
  IF ~  !GlobalGT("Ginafae_Promise","GLOBAL",0)
~ THEN REPLY #19506 /* ~Do you want me to take care of Marketh for you?~ */ GOTO 10
  IF ~  !Global("Malavon_Curse","GLOBAL",1)
~ THEN REPLY #19507 /* ~Why don't you just leave?~ */ DO ~SetGlobal("Malavon_Curse","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #19508 /* ~Farewell, Ginafae.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #19454 /* ~Thank you. I understand why you're here. It has something to do with Poquelin, doesn't it? Listen, I know this will sound crazy, but I'm sure that Marketh could be a better person somehow if he could just get out of here.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #19455 /* ~If you want to break up Poquelin's army, you'll need each of the lieutenant's badges. Marketh has one. They open an invisible barrier at the back of the fallen temple. Brother Perdiem and his undead fellows watch over it. Whatever you need to do, please... don't hurt Marketh. It's not his fault that he does bad things...~ */
  IF ~~ THEN REPLY #19509 /* ~Farewell, Ginafae.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 19 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 15 // from:
  SAY #19456 /* ~H... hello again. Did you want something?~ */
  IF ~  !Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #19515 /* ~So, what really happened to your eye?~ */ GOTO 6
  IF ~~ THEN REPLY #19516 /* ~How did you wind up here?~ */ GOTO 11
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
!Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #19517 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 17
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #19518 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 18
  IF ~~ THEN REPLY #19527 /* ~No, not right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.1 10.2
  SAY #19457 /* ~In that case, we have nothing to talk about. Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 8.1 15.2
  SAY #19458 /* ~I could, but... I, I need to stay here with Marketh. He needs me. Thank you for trying to help me, though...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 8.2 15.3
  SAY #19459 /* ~Now that Marketh has left, I... I suppose there's no reason for me to stay here. I... I don't know what else to do. I suppose I should take the potion and leave this dead palace. Thank you for your help, and farewell.~ */
  IF ~~ THEN REPLY #19519 /* ~Farewell, Ginafae.~ */ DO ~TakePartyItem("PNull")
AddXP2DA("Level_10_Average")
DisplayString(Player1,19537)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  Global("Marketh_Dead","GLOBAL",1)
~ THEN BEGIN 19 // from:
  SAY #19460 /* ~*sob* *sob* You... you killed him. You killed Marketh! You didn't have to, but you did it anyway. Why? WHY?!~ */
  IF ~~ THEN REPLY #19522 /* ~I didn't see any other way to deal with him.~ */ GOTO 20
  IF ~~ THEN REPLY #19523 /* ~I'm sorry, I...~ */ GOTO 20
  IF ~~ THEN REPLY #19524 /* ~Ah, shut up, wench.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1 19.2
  SAY #19461 /* ~Just... just GET AWAY FROM ME! *sob* *sob*~ */
  IF ~~ THEN EXIT
END
