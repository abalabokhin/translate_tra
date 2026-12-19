// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRRAZVA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRRAZVA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82552 /* ~What—who are you? What are you doing here?~ */
  IF ~~ THEN REPLY #82553 /* ~I am <CHARNAME>. I've come to free your prisoners.~ */ GOTO 6
  IF ~  CheckStatGT(Player1,11,STR)
~ THEN REPLY #82554 /* ~My name is <CHARNAME>. I was with a traveling carnival, but I seem to have lost my way.~ */ GOTO 3
  IF ~  CheckStatLT(Player1,12,STR)
~ THEN REPLY #82554 /* ~My name is <CHARNAME>. I was with a traveling carnival, but I seem to have lost my way.~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82555 /* ~I'm killing a Shar-worshipping fool.~ */ EXTERN ~RASAA25J~ 202
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82555 /* ~I'm killing a Shar-worshipping fool.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.4 6.0 8.0 9.5
  SAY #82557 /* ~MY BROTHERS, WE ARE ATTACKED!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_lumber_camp","oh4200",1)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 9.0
  SAY #82558 /* ~Be off with you.~ */
  IF ~~ THEN REPLY #82559 /* ~I'm afraid I cannot leave here while you hold these dwarves prisoner.~ */ GOTO 6
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82560 /* ~Gladly.~ */ EXTERN ~RASAA25J~ 205
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82560 /* ~Gladly.~ */ GOTO 7
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82561 /* ~In a moment. The last moment you have left.~ */ EXTERN ~RASAA25J~ 204
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82561 /* ~In a moment. The last moment you have left.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #82562 /* ~That's unfortunate for you, but good news for me. I could use another set of hands.~ */
  IF ~~ THEN REPLY #82563 /* ~I'm afraid I can't help you.~ */ GOTO 9
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82564 /* ~I'm afraid it's worse news than you realize, you Sharran thug.~ */ EXTERN ~RASAA25J~ 203
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82564 /* ~I'm afraid it's worse news than you realize, you Sharran thug.~ */ GOTO 8
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82565 /* ~I could never consider myself unfortunate while I've Sharrans to slay.~ */ EXTERN ~RASAA25J~ 204
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82565 /* ~I could never consider myself unfortunate while I've Sharrans to slay.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #82569 /* ~You should listen to your friend. You'll live a longer and happier life if you do.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.4 3.4
  SAY #82570 /* ~Brothers, to me! I am attacked!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_lumber_camp","oh4200",1)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 2.0
  SAY #82571 /* ~A noble sentiment, <PRO_SIRMAAM>. I hope you're happy to die for it.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 2.2 4.0
  SAY #82572 /* ~Get out of my sight.~ */
  IF ~~ THEN DO ~SetGlobalTimer("ohr_razvan_leave","locals",310)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.2
  SAY #82573 /* ~Your presence here is no accident.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 9 // from: 3.0
  SAY #82574 /* ~You act like you have a choice in the matter.~ */
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82575 /* ~We are defined by our choices, monk. Make your next one very carefully.~ */ GOTO 2
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82575 /* ~We are defined by our choices, monk. Make your next one very carefully.~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82576 /* ~I think I'll just leave now, if it's all right with you.~ */ EXTERN ~RASAA25J~ 206
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82576 /* ~I think I'll just leave now, if it's all right with you.~ */ GOTO 11
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82577 /* ~You act like you're not about to meet your end.~ */ EXTERN ~RASAA25J~ 204
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82577 /* ~You act like you're not about to meet your end.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from: 9.1 11.0
  SAY #82579 /* ~Brothers, to me!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_lumber_camp","oh4200",1)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.3
  SAY #82580 /* ~You're not going anywhere.~ */
  IF ~~ THEN GOTO 10
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 12 // from:
  SAY #82581 /* ~I told you to leave. You should've listened to me.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #82582 /* ~Brothers, to me!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_lumber_camp","oh4200",1)
Shout(151)
Enemy()
~ EXIT
END
