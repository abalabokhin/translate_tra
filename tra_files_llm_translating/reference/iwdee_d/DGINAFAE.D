// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGINAFAE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGINAFAE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 27 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7942 /* ~H... hello.~ */
  IF ~~ THEN REPLY #10535 /* ~Well met... may I have the pleasure of your name?~ */ GOTO 1
  IF ~~ THEN REPLY #10537 /* ~What kind of greeting is that? Didn't your parents teach you any manners?~ */ GOTO 2
  IF ~~ THEN REPLY #10538 /* ~Dark elf scum. I should kill you for even *thinking* of speaking to me.~ */ GOTO 3
  IF ~~ THEN REPLY #10539 /* ~What happened to your eye? Did someone hit you?~ */ GOTO 4
  IF ~~ THEN REPLY #620 /* ~Sorry to disturb you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10541 /* ~My name is Ginafae.~ */
  IF ~~ THEN REPLY #10542 /* ~Ginafae... not a big talker, are you, Ginafae?~ */ GOTO 5
  IF ~~ THEN REPLY #10543 /* ~That's a beautiful name for a beautiful woman. But... what happened to your eye, Ginafae?~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #10544 /* ~A typical drow name. It doesn't surprise me.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 6.2 9.1
  SAY #10545 /* ~I... I'm sorry...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2
  SAY #10546 /* ~I... I...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.1
  SAY #10547 /* ~I... I accidentally fell... down the stairs.~ */
  IF ~  CheckStatGT(LastTalkedToBy,12,INT)
~ THEN REPLY #10548 /* ~Rrrriiight. If you say so. So, seriously, who did that to you?~ */ GOTO 6
  IF ~  CheckStatLT(LastTalkedToBy,13,INT)
~ THEN REPLY #10549 /* ~Oops. You should probably be more careful.~ */ GOTO 7
  IF ~~ THEN REPLY #10550 /* ~Hmm. I should probably go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #10551 /* ~No. I don't get a chance to talk to people very much. Marketh doesn't have many visitors, and I... I can't really leave.~ */
  IF ~~ THEN REPLY #10552 /* ~Why not?~ */ DO ~SetGlobal("Malavon_Curse","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #10553 /* ~Marketh? Is he the person who hit you?~ */ GOTO 6
  IF ~~ THEN REPLY #10554 /* ~Well, I probably shouldn't upset Marketh. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.1 19.0
  SAY #10555 /* ~Please don't hurt him! It's not Marketh's fault. It's mine, really. I shouldn't have made him angry.~ */
  IF ~~ THEN REPLY #10556 /* ~How did you make him angry?~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #10557 /* ~Hurt him? I'm going to smash his face in if I ever meet him.~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ GOTO 10
  IF ~~ THEN REPLY #10558 /* ~Yeah, you probably did. Drow scum make me angry whenever I realize they're alive.~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #10561 /* ~I don't want to make him angry, either. So... I think I'll just leave. Farewell.~ */ DO ~SetGlobal("Ginafae_Eye","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #10568 /* ~I... I'll try.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0 10.3 12.1
  SAY #10569 /* ~My... brother Malavon. He placed a series of spells on me. If I ever cross the boundaries of the palace, the first two spells will destroy my natural resistance to magic. The third spell will extinguish my life force.~ */
  IF ~~ THEN REPLY #10570 /* ~Well, you stick by your family. That's what I always say.~ */ GOTO 11
  IF ~~ THEN REPLY #34563 /* ~Nice brother. Why did he do that?~ */ GOTO 11
  IF ~~ THEN REPLY #10574 /* ~Ouch. I should be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #10579 /* ~I... I spoke to him in drow. It was wrong of me.~ */
  IF ~~ THEN REPLY #10581 /* ~Well, it certainly doesn't warrant Marketh beating you. Do you want me to take care of him for you?~ */ GOTO 10
  IF ~~ THEN REPLY #10582 /* ~Yes. It was wrong. Drow is gutter speech.~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from: 6.1 9.0 12.0
  SAY #10583 /* ~No! Please, don't. Whatever he's done, you must promise me you won't hurt him.~ */
  IF ~~ THEN REPLY #10584 /* ~Okay. I promise I won't hurt him.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #10585 /* ~Sorry, I can't promise you anything.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",2)
~ GOTO 24
  IF ~~ THEN REPLY #10586 /* ~No way. He's dead. Have no doubts about it, when I find him, it's over.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",2)
~ GOTO 24
  IF ~~ THEN REPLY #10995 /* ~Why don't you just leave?~ */ DO ~SetGlobal("Malavon_Curse","GLOBAL",1)
SetGlobal("Ginafae_Promise","GLOBAL",2)
~ GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 8.0 8.1 19.1
  SAY #10587 /* ~I should have seen it coming. I abused Malavon constantly while he was growing up. When Revered Brother Poquelin and his lieutenants met with my people, I slighted Marketh. I wouldn't speak to him because he was male. Instead, I spoke with Maiden Ilmadia. After long discussion, our city could find no reason to ally with Poquelin.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #10588 /* ~Unlike the rest of my people, Malavon wanted to join with the Revered Brother. I discovered this, so he abducted me and took me to Marketh for "safekeeping." They eventually found out anyway. Now Poquelin is planning some sort of assault on my former home. And I... I am left here with Marketh.~ */
  IF ~  !GlobalGT("Ginafae_Promise","GLOBAL",0)
~ THEN REPLY #10590 /* ~Do you want me to take care of Marketh for you?~ */ GOTO 10
  IF ~~ THEN REPLY #19439 /* ~Farewell, Ginafae.~ */ GOTO 8
END

IF ~~ THEN BEGIN 13 // from: 10.0 20.0 22.0
  SAY #10591 /* ~Thank you. I understand why you're here. It has something to do with Poquelin, doesn't it? Listen, I know this will sound crazy, but I'm sure that Marketh could be a better person somehow if he could just get out of here.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #10593 /* ~If you want to break up Poquelin's army, you'll need each of the lieutenant's badges. Marketh has one. They open an invisible barrier at the back of the fallen temple. Brother Perdiem and his undead fellows watch over it. Whatever you need to do, please... don't hurt Marketh. It's not his fault that he does bad things...~ */
  IF ~~ THEN REPLY #10595 /* ~Farewell, Ginafae.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #10594 /* ~If I did, he'd kill me. I have fallen from favor with Lloth. I have no magic, and no weapons. Marketh is an accomplished fighter. I would never be able to escape. Don't try to confront him, either. He has a ring that allows him to teleport around Lower Dorn's Deep at his will.~ */
  IF ~  !PartyHasItem("RingCop")
~ THEN REPLY #10597 /* ~Well, then... could you steal the ring?~ */ GOTO 16
  IF ~  PartyHasItem("RingCop")
~ THEN REPLY #10598 /* ~Actually, I've already had a copy of that ring made. Here you go.~ */ DO ~TakePartyItem("RingCop")
SetGlobal("Marketh_Ring","GLOBAL",5)
AddJournalEntry(34271,QUEST)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #10599 /* ~It's certainly possible, but he would notice its absence almost immediately. He always wears it.~ */
  IF ~~ THEN REPLY #10602 /* ~Hmm... that is a problem. Maybe I'll think of something. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1 21.0
  SAY #10603 /* ~Oh yes, that will certainly do. Oh... you must have had Norl make this. That poor little man. I never really cared about the suffering of others until I had to suffer. I know that if I ever get out of here, I can't expect anyone to show charity towards me... not after what my race has done.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #10604 /* ~Quickly, now, you must leave. Marketh must not suspect. Come back in a day and the deed should be done.~ */
  IF ~~ THEN REPLY #10605 /* ~Be careful, Ginafae. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #10606 /* ~Sure. Whatever. Farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 27 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 19 // from:
  SAY #10609 /* ~H... hello again. Did you want something?~ */
  IF ~  !Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #10616 /* ~So, what really happened to your eye?~ */ GOTO 6
  IF ~~ THEN REPLY #10621 /* ~How did you wind up here?~ */ GOTO 11
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
!Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #18844 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 25
  IF ~  Global("Malavon_Curse","GLOBAL",1)
PartyHasItem("PNull")
Global("Marketh_Gone","GLOBAL",1)
~ THEN REPLY #18845 /* ~Ginafae, I found this potion. It destroys magical effects on people who drink it. Do you think that you could use it to remove Malavon's contingency spells?~ */ GOTO 26
END

IF ~~ THEN BEGIN 20 // from:
  SAY #10623 /* ~I might be able to... but you have to promise not to hurt him.~ */
  IF ~~ THEN REPLY #10584 /* ~Okay. I promise I won't hurt him.~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #10585 /* ~Sorry, I can't promise you anything.~ */ GOTO 22
  IF ~~ THEN REPLY #10586 /* ~No way. He's dead. Have no doubts about it, when I find him, it's over.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from:
  SAY #10628 /* ~I could, but he'd notice immediately.~ */
  IF ~  PartyHasItem("RingCop")
~ THEN REPLY #10629 /* ~Actually, I've already had a copy of that ring made. Here you go.~ */ DO ~TakePartyItem("RingCop")
SetGlobal("Marketh_Ring","GLOBAL",5)
AddJournalEntry(15780,QUEST)
~ GOTO 17
  IF ~~ THEN REPLY #10630 /* ~Hmm. That is a problem. I'll see what I can do.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1 20.2
  SAY #10631 /* ~If you're going to hurt him, I won't help you. It's as simple as that.~ */
  IF ~~ THEN REPLY #10632 /* ~Oh, all right. I promise I won't hurt him. Will you steal the ring now?~ */ DO ~SetGlobal("Ginafae_Promise","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #10634 /* ~You have to get out of here before Marketh sees you! Come back later.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 10.1 10.2
  SAY #10998 /* ~In that case, we have nothing to talk about. Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 19.2
  SAY #18846 /* ~I could, but... I, I need to stay here with Marketh. He needs me. Thank you for trying to help me, though...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 19.3
  SAY #18847 /* ~Now that Marketh has left, I... I suppose there's no reason for me to stay here. I... I don't know what else to do. I suppose I should take the potion and leave this dead palace. Thank you for your help, and farewell.~ */
  IF ~~ THEN REPLY #18851 /* ~Farewell, Ginafae.~ */ DO ~TakePartyItem("PNull")
AddXP2DA("Level_10_Average")
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #18848 /* ~*sob* *sob* You... you killed him. You killed Marketh! You didn't have to, but you did it anyway. Why? WHY?!~ */
  IF ~~ THEN REPLY #18852 /* ~I didn't see any other way to deal with him.~ */ GOTO 28
  IF ~~ THEN REPLY #18853 /* ~I'm sorry, I...~ */ GOTO 28
  IF ~~ THEN REPLY #18854 /* ~Ah, shut up, wench.~ */ GOTO 28
  IF ~  Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #18855 /* ~It's your fault, Ginafae. I killed him because of what he did to you.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1 27.2
  SAY #18849 /* ~Just... just GET AWAY FROM ME! *sob* *sob*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.3
  SAY #18850 /* ~*sob* Well, then... *sob* If it's my fault, I'll pay the price...~ */
  IF ~~ THEN REPLY #18856 /* ~What?~ */ DO ~Kill(Myself)
~ EXIT
END
