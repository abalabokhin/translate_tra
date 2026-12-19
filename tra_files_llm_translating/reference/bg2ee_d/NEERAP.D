// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEERAP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEERAP~

IF ~  Global("KickedOut","LOCALS",0)
!HappinessLT(Myself,-290)
GlobalLT("NeeraRomanceCounter","LOCALS",10)
~ THEN BEGIN 0 // from:
  SAY #88476 /* ~You really want me to go? Constant peril and endless hikes aside, I thought we were having fun. ~ [OH88476] */
  IF ~  GlobalLT("OHN_ENTER_REFUGE","GLOBAL",2)
!AreaCheck("AR0601")
!AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN REPLY #88477 /* ~Sorry, Neera, you must go for now. Perhaps you can join me later.~ */ GOTO 1
  IF ~  GlobalGT("OHN_ENTER_REFUGE","GLOBAL",1)
!AreaCheck("AR0601")
!AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN REPLY #88477 /* ~Sorry, Neera, you must go for now. Perhaps you can join me later.~ */ GOTO 2
  IF ~  !AreaCheck("OH6300")
~ THEN REPLY #88553 /* ~Wait for me here. I'll return for you when I need you.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~~ THEN REPLY #88478 /* ~You're right. Please stay.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0 5.0
  SAY #88479 /* ~Very well. If you make it to the wild mages' camp, I'll be right behind you.~ [OH88479] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",343,1659,SW)
~ EXIT
  IF ~  AreaCheck("OH6100")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([343.1659])
Face(SW)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.1 5.1
  SAY #88480 /* ~Very well. You know where to find me if you change your mind?~ [OH88480] */
  IF ~  !AreaCheck("OH6100")
Global("OHN_REFUGE_BURNED","GLOBAL",0)
~ THEN REPLY #88481 /* ~Yes, the Hidden Refuge. Goodbye for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",1402,1151,SW)
~ EXIT
  IF ~  !AreaCheck("OH6200")
Global("OHN_REFUGE_BURNED","GLOBAL",1)
~ THEN REPLY #88481 /* ~Yes, the Hidden Refuge. Goodbye for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6200",1402,1151,SW)
~ EXIT
  IF ~  AreaCheck("OH6100")
~ THEN REPLY #88482 /* ~Yes. Right here.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1402.1151])
Face(SW)
~ EXIT
  IF ~  AreaCheck("OH6200")
~ THEN REPLY #88482 /* ~Yes. Right here.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1402.1151])
Face(SW)
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",0)
!HappinessLT(Myself,-290)
GlobalGT("NeeraRomanceCounter","LOCALS",9)
~ THEN BEGIN 3 // from:
  SAY #88483 /* ~You want me to leave?! But I—*sigh* If you think it's for the best, I understand. But I'm a little confused.~ [OH88483] */
  IF ~~ THEN REPLY #88484 /* ~Confused? About what? Leave for now. Perhaps you can join me later.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 4
  IF ~~ THEN REPLY #88485 /* ~This isn't easy for me, but I think it's best that you stay out of danger.~ */ GOTO 5
  IF ~~ THEN REPLY #88486 /* ~You're right, I'm behaving foolishly. Forget I said anything—let's go.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #88487 /* ~I get it.~ [OH88487] */
  IF ~~ THEN GOTO 1
  IF ~  GlobalGT("OHN_ENTER_REFUGE","GLOBAL",1)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #88488 /* ~Stay out of danger? I AM danger. ...Okay, that's overstating things, but now I'm even more confused than I was. But if you insist—~ [OH88488] */
  IF ~  GlobalLT("OHN_ENTER_REFUGE","GLOBAL",2)
~ THEN REPLY #88489 /* ~I do.~ */ GOTO 1
  IF ~  GlobalGT("OHN_ENTER_REFUGE","GLOBAL",1)
~ THEN REPLY #88489 /* ~I do.~ */ GOTO 2
  IF ~~ THEN REPLY #88486 /* ~You're right, I'm behaving foolishly. Forget I said anything—let's go.~ */ DO ~JoinParty()
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
!Global("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 6 // from:
  SAY #88491 /* ~Hey! Do I get to join you or what? You could use my levelheaded advice, tactical wisdom, and moral clarity.~ [OH88491] */
  IF ~  ReputationGT(Player1,1)
~ THEN REPLY #88492 /* ~Yes. I'd like to have you in my party.~ */ GOTO 7
  IF ~  ReputationLT(Player1,2)
~ THEN REPLY #88492 /* ~Yes. I'd like to have you in my party.~ */ GOTO 9
  IF ~  ReputationGT(Player1,1)
~ THEN REPLY #88493 /* ~You forgot to mention your gentle humility. Yes and yes! Let's get going.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~  ReputationGT(Player1,1)
~ THEN REPLY #88494 /* ~You may come if you keep quiet and make yourself useful.~ */ GOTO 8
  IF ~  ReputationLT(Player1,2)
~ THEN REPLY #88494 /* ~You may come if you keep quiet and make yourself useful.~ */ GOTO 9
  IF ~~ THEN REPLY #88495 /* ~Not right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #88496 /* ~Great!~ [OH88496] */
  IF ~~ THEN REPLY #88497 /* ~I hope it will be. Off we go.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #88498 /* ~Actually, I've reconsidered. Perhaps I'll return later.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.3
  SAY #88499 /* ~Very quiet! Very useful! I'm basically a large sack.~ [OH88499] */
  IF ~~ THEN REPLY #88497 /* ~I hope it will be. Off we go.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #88498 /* ~Actually, I've reconsidered. Perhaps I'll return later.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.1 6.4
  SAY #88500 /* ~You want me to travel with you? Clean up your act, <CHARNAME>, and I'll consider it.~ [OH88500] */
  IF ~~ THEN EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
Global("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 10 // from:
  SAY #88501 /* ~You've changed your mind? You want me to go to the enclave with you?~ [OH88501] */
  IF ~~ THEN REPLY #88502 /* ~Yes. Please join us.~ */ GOTO 12
  IF ~~ THEN REPLY #88503 /* ~No. I was just checking up on you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #88504 /* ~Checking up on me? What does that even mean? If you don't want my help, this conversation is kind of pointless, isn't it?~ [OH88504] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #88505 /* ~Great!~ [OH88505] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #88506 /* ~But I'm a little worried the damage is already done. We need to get to the enclave as soon as possible.~ [OH88506] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 14 // from:
  SAY #88507 /* ~I can't take any more of this. I'm not judging, really, I'm not. It's just that—oh, by the Hells! I AM judging. How can you keep going on like this? I have to leave. You've hurt way too many people. I have to get out of here.~ [OH88507] */
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",0)
GlobalGT("OHN_ENTER_REFUGE","GLOBAL",1)
~ THEN REPLY #88508 /* ~Neera, come back! I demand it!~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",1402,1151,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",0)
GlobalGT("OHN_ENTER_REFUGE","GLOBAL",1)
~ THEN REPLY #88509 /* ~Suit yourself, weakling.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",1402,1151,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",0)
GlobalLT("OHN_ENTER_REFUGE","GLOBAL",2)
~ THEN REPLY #88508 /* ~Neera, come back! I demand it!~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",343,1659,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",0)
GlobalLT("OHN_ENTER_REFUGE","GLOBAL",2)
~ THEN REPLY #88509 /* ~Suit yourself, weakling.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6100",343,1659,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",1)
~ THEN REPLY #88508 /* ~Neera, come back! I demand it!~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6200",1402,1151,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",1)
~ THEN REPLY #88509 /* ~Suit yourself, weakling.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("OH6200",1402,1151,SW)
~ EXIT
END
