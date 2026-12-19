// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNQUAID.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNQUAID~

IF ~  Global("ohn_fortnight","locals",0)
~ THEN BEGIN 0 // from:
  SAY #89491 /* ~Hark, wayward wanderer! I set out a fortnight ago. Turn around, turn around: The path ahead is treacherous and leads nowhere.~ [OH89491] */
  IF ~~ THEN REPLY #89492 /* ~Tell me, friend, what I can do to aid you? I see your cart has broken down.~ */ DO ~SetGlobal("ohn_fortnight","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #89493 /* ~The path I'm on is always treacherous. Whatever dangers lie ahead, I'm sure I can deal with them.~ */ DO ~SetGlobal("ohn_fortnight","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #89494 /* ~Nonsense—the path must lead somewhere. What do you know of the hidden camp nearby?~ */ DO ~SetGlobal("ohn_fortnight","locals",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 6.0
  SAY #89495 /* ~You can do nothing for me. It's been a fortnight since I set out. Turn around, turn around.~ [OH89495] */
  IF ~~ THEN REPLY #89496 /* ~If you've been traveling so long, you must be weary and hungry. Let me help.~ */ GOTO 4
  IF ~~ THEN REPLY #89497 /* ~Where were you going to, and what are you doing here?~ */ GOTO 5
  IF ~~ THEN REPLY #89498 /* ~Tell me what you know of the hidden camp.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #89499 /* ~Nay, wanderer; I set out a fortnight ago, and look what has become of my cart. Turn around.~ [OH89499] */
  IF ~~ THEN REPLY #89500 /* ~Poor fellow! Perhaps I can help you, then?~ */ GOTO 1
  IF ~~ THEN REPLY #89501 /* ~I can defend myself better than your cart.~ */ GOTO 6
  IF ~~ THEN REPLY #89502 /* ~Have you seen any sign of the hidden camp nearby?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2 4.1 6.1
  SAY #89503 /* ~I know nothing of a hidden camp. It's been a fortnight since I set out. Turn around.~ [OH89503] */
  IF ~~ THEN REPLY #89504 /* ~Is there anything I can do to help? You seem to be in quite the predicament.~ */ GOTO 5
  IF ~~ THEN REPLY #89505 /* ~I don't think so. I must go on.~ */ GOTO 5
  IF ~~ THEN REPLY #89506 /* ~Do not try my patience. You know more of this camp than you say. What are you hiding?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #89507 /* ~No, no; you can do nothing for me. I've been on the road a fortnight, you see. Turn around, turn around.~ [OH89507] */
  IF ~~ THEN REPLY #89508 /* ~There's no need to be so stubborn and proud, friend! There must be plenty I can do, no matter how long you've been out here.~ */ GOTO 5
  IF ~~ THEN REPLY #89509 /* ~Well, then, do you know anything about the hidden camp nearby?~ */ GOTO 3
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #89510 /* ~Goodbye, then. If you don't want my help, I must be on my way.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
IfValidForPartyDialogue("neera")
~ THEN REPLY #89510 /* ~Goodbye, then. If you don't want my help, I must be on my way.~ */ EXTERN ~NEERAJ~ 73
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("jan")
~ THEN REPLY #89510 /* ~Goodbye, then. If you don't want my help, I must be on my way.~ */ EXTERN ~JANJ~ 200
  IF ~  !IfValidForPartyDialogue("jaheira")
IfValidForPartyDialogue("aerie")
~ THEN REPLY #89510 /* ~Goodbye, then. If you don't want my help, I must be on my way.~ */ EXTERN ~AERIEJ~ 237
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN REPLY #89510 /* ~Goodbye, then. If you don't want my help, I must be on my way.~ */ EXTERN ~JAHEIRAJ~ 551
END

IF ~~ THEN BEGIN 5 // from: 1.1 1.2 2.2 3.0 3.1 3.2 4.0
  SAY #89511 /* ~I've been on the road for a fortnight, and I set out a fortnight ago. Turn around.~ [OH89511] */
  IF ~~ THEN REPLY #89512 /* ~I don't really understand.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 7
  IF ~~ THEN REPLY #89513 /* ~Let's change the subject. Perhaps you can answer some other questions?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 7
  IF ~  !IfValidForPartyDialogue("jan")
~ THEN REPLY #89514 /* ~Must all gnomes persist in this sort of nonsense?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 7
  IF ~  IfValidForPartyDialogue("jan")
~ THEN REPLY #89514 /* ~Must all gnomes persist in this sort of nonsense?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~JANJ~ 198
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXIT
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
IfValidForPartyDialogue("neera")
~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~NEERAJ~ 73
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("jan")
~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~JANJ~ 200
  IF ~  !IfValidForPartyDialogue("jaheira")
IfValidForPartyDialogue("aerie")
~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~AERIEJ~ 237
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~JAHEIRAJ~ 551
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #89516 /* ~But, wayward wanderer, it has been a fortnight since I set out. Go no further.~ [OH89516] */
  IF ~~ THEN REPLY #89517 /* ~It seems your troubles have addled you somewhat. How may I be of assistance?~ */ GOTO 1
  IF ~~ THEN REPLY #89518 /* ~I grow tired of this! Where is the camp?~ */ GOTO 3
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #89519 /* ~It is time for me to go, I think. Farewell.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
IfValidForPartyDialogue("neera")
~ THEN REPLY #89519 /* ~It is time for me to go, I think. Farewell.~ */ EXTERN ~NEERAJ~ 73
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("jan")
~ THEN REPLY #89519 /* ~It is time for me to go, I think. Farewell.~ */ EXTERN ~JANJ~ 200
  IF ~  !IfValidForPartyDialogue("jaheira")
IfValidForPartyDialogue("aerie")
~ THEN REPLY #89519 /* ~It is time for me to go, I think. Farewell.~ */ EXTERN ~AERIEJ~ 237
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN REPLY #89519 /* ~It is time for me to go, I think. Farewell.~ */ EXTERN ~JAHEIRAJ~ 551
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1 5.2
  SAY #89520 /* ~A fortnight.~ [OH89520] */
  IF ~~ THEN REPLY #89521 /* ~You're making no sense. What do you mean?~ */ GOTO 10
  IF ~~ THEN REPLY #89522 /* ~I'll put up with this no longer. Speak clearly or stand aside!~ */ GOTO 10
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXIT
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("jan")
IfValidForPartyDialogue("neera")
~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXTERN ~NEERAJ~ 73
  IF ~  !IfValidForPartyDialogue("jaheira")
!IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("jan")
~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXTERN ~JANJ~ 200
  IF ~  !IfValidForPartyDialogue("jaheira")
IfValidForPartyDialogue("aerie")
~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXTERN ~AERIEJ~ 237
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXTERN ~JAHEIRAJ~ 551
END

IF ~  Global("ohn_fortnight","locals",1)
~ THEN BEGIN 8 // from:
  SAY #89511 /* ~I've been on the road for a fortnight, and I set out a fortnight ago. Turn around.~ [OH89511] */
  IF ~~ THEN REPLY #89512 /* ~I don't really understand.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 9
  IF ~~ THEN REPLY #89513 /* ~Let's change the subject. Perhaps you can answer some other questions?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 9
  IF ~  !IfValidForPartyDialogue("jan")
~ THEN REPLY #89514 /* ~Must all gnomes persist in this sort of nonsense?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ GOTO 9
  IF ~  IfValidForPartyDialogue("jan")
~ THEN REPLY #89514 /* ~Must all gnomes persist in this sort of nonsense?~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXTERN ~JANJ~ 199
  IF ~~ THEN REPLY #89515 /* ~There is something... off about this. Goodbye, stranger.~ */ DO ~SetGlobal("ohn_fortnight","locals",2)
~ EXIT
END

IF ~  Global("ohn_fortnight","locals",2)
~ THEN BEGIN 9 // from: 8.0 8.1 8.2
  SAY #89520 /* ~A fortnight.~ [OH89520] */
  IF ~~ THEN REPLY #89521 /* ~You're making no sense. What do you mean?~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ GOTO 10
  IF ~~ THEN REPLY #89522 /* ~I'll put up with this no longer. Speak clearly or stand aside!~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ GOTO 10
  IF ~~ THEN REPLY #89523 /* ~All right then. May you enjoy many more fortnights in this desolate place. Farewell.~ */ DO ~SetGlobal("ohn_fortnight","locals",3)
~ EXIT
END

IF ~  Global("ohn_fortnight","locals",3)
~ THEN BEGIN 10 // from: 7.0 7.1 9.0 9.1
  SAY #89525 /* ~A FORTNIGHT! A FORTNIGHT!~ [OH89525] */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,TRAP_FIREBALL)
~ EXIT
END
