// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VALYG25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VALYG25A~

IF ~Global("ValygarSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65660 /* ~Well. There's quite a few things that I could have named off as being possible to happen before the end of the day. Meeting you again wouldn't have been one of them. ...Where are we?~ [VALY2501] */
  IF ~~ THEN REPLY #65663 /* ~It's a long story, Valygar.~ */ DO ~SetGlobal("ValygarSummoned","GLOBAL",2)~ GOTO 1
  IF ~~ THEN REPLY #65666 /* ~I wouldn't have called you if it weren't important.~ */ DO ~SetGlobal("ValygarSummoned","GLOBAL",2)~ GOTO 1
  IF ~Gender(Player1,FEMALE)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #65672 /* ~Well, it's good to see you again, regardless of the circumstances.~ */ DO ~SetGlobal("ValygarSummoned","GLOBAL",2)~ GOTO 2
  IF ~OR(2)
Gender(Player1,MALE)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #65664 /* ~Well, it's good to see you again, regardless of the circumstances.~ */ DO ~SetGlobal("ValygarSummoned","GLOBAL",2)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #65667 /* ~Oh, of that I have no doubt. I always get dragged into events full of strange magic, whether I like it or not.~ */
  IF ~Gender(Player1,FEMALE)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #65668 /* ~Well, it's good to see you again, regardless of the circumstances.~ */ GOTO 2
  IF ~OR(2)
Gender(Player1,MALE)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #65673 /* ~Well, it's good to see you again, regardless of the circumstances.~ */ GOTO 3
  IF ~~ THEN REPLY #65669 /* ~I need your help, Valygar.~ */ GOTO 4
  IF ~~ THEN REPLY #65670 /* ~I need a ranger in the party.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #65671 /* ~It's... good to see you too, <CHARNAME>. I must admit, I've thought about you since we last met. I would like to travel with you again.~ */
  IF ~~ THEN REPLY #65677 /* ~Good... let's go, then.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65678 /* ~Wait here for a while, then, and I'll deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.1
  SAY #65674 /* ~I would return your greeting a little more heartily if I didn't wonder what was in store for me, <CHARNAME>. You need an adventuring companion?~ */
  IF ~~ THEN REPLY #65675 /* ~Yes, that's it exactly.~ */ GOTO 4
  IF ~~ THEN REPLY #65676 /* ~I need a ranger.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #65679 /* ~I've never been one to turn down an adventure, to be honest. And I suspect you just may need my help, after all. I'll join you, <CHARNAME>.~ */
  IF ~~ THEN REPLY #65680 /* ~Good, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65681 /* ~Wait here awhile, then, and I'll deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.3 3.1
  SAY #65682 /* ~So it's like that, is it? Well, I can't say that I have any great objections to adventure. And I'd hesitate to ask what the alternatives are. Very well, <CHARNAME>, one ranger you have.~ */
  IF ~~ THEN REPLY #65683 /* ~Good, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65684 /* ~Wait here, then, and I'll deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.1 4.1 5.1
  SAY #65685 /* ~Hurry up and wait, eh? I'm a patient man... I can wait awhile, if that's what you want.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1543.1721])
Face(0)~ EXIT
END

IF ~Global("ValygarSummoned","GLOBAL",2)~ THEN BEGIN 7 // from:
  SAY #65686 /* ~Hm? Have you changed your mind? You want me to join you now?~ [VALY2516] */
  IF ~~ THEN REPLY #65687 /* ~Yes, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65688 /* ~Not yet. Wait here a while longer.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #65689 /* ~If you like. It's not exactly the largest place to explore, but I'll find something to do in the meantime.~ */
  IF ~~ THEN EXIT
END
