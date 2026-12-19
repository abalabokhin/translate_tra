// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNGRL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNGRL01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #40212 /* ~Hey! Hey, you! Give me your damn coat... NOW!~ */
  IF ~~ THEN REPLY #40213 /* ~My coat? Why do you want my coat?~ */ GOTO 1
  IF ~~ THEN REPLY #40214 /* ~But I don't have a coat...~ */ GOTO 2
  IF ~~ THEN REPLY #40215 /* ~I'm not giving you anything... so back off!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40216 /* ~Why else would I want it, huh? I'm Missy... the coat check girl! And I'm the best damn coat check girl that Aran's ever had! Nothing stolen here, I watch them coat like a HAWK!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #40217 /* ~Don't you lie to ME! I'm Missy, the coat check girl... and I'm the best damn coat check girl that Aran's ever had! No coats go missing here—I watch 'em like a HAWK!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #40218 /* ~Rotten little kobold! Think you can push Missy around? I'm the best coat check girl that Aran's ever had! So when I say I want your coat, GIVE ME YOUR DAMN COAT!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #40219 /* ~All the trainees around here... they slink around like they think I can't see 'em. They try to steal things out of the coat, try to steal the coats themselves! But that only works once on ME, <PRO_GIRLBOY>!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #40220 /* ~Last time I left my post even for a SECOND, I come back and ALL the coats are gone. Not even a speck of dust left! Well, no one's making a fool out of Missy anymore! NO ONE!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #40221 /* ~So for the last time: Hand... over... the... COAT!~ */
  IF ~~ THEN REPLY #40222 /* ~I don't have a coat to give you.~ */ GOTO 7
  IF ~~ THEN REPLY #40223 /* ~I have a cloak, if you want it...~ */ GOTO 8
  IF ~~ THEN REPLY #40224 /* ~I've had enough of this...~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #40225 /* ~What?! You don't have one?! You think they put a coat room in this place for NOTHING?! Get out of my sight, weirdo! What kind of coatless thief do you think you are, anyway?! BAH!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #40226 /* ~A cloak?! This is a COAT room, not a CLOAK room! You think I don't have enough problems that I have to expand my enterprise here?! Watch over cloaks, too?! Get outta my sight! BAH!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #40227 /* ~YOU'VE had enough?! I've had enough of you, you coatless little weirdo! Go ahead... go ahead and think you'll be a good enough thief if you don't even have a coat... see if I care! BAH!~ */
  IF ~~ THEN EXIT
END

IF ~!NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
Name("Minsc",LastTalkedToBy)
Global("Missy1","LOCALS",0)~ THEN BEGIN 10 // from:
  SAY #40228 /* ~Are you bothering me again?! And what the hell is THAT?! Some kind of furry glove? I don't watch gloves, so get it outta here!~ */
  IF ~~ THEN DO ~SetGlobal("Missy1","LOCALS",1)~ EXTERN ~MINSCJ~ 86
END

IF ~~ THEN BEGIN 11 // from:
  SAY #40229 /* ~Oh, so now this is a HAMSTER check room?! Why, I oughta...~ */
  IF ~~ THEN EXIT
END

IF ~!NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
Name("Viconia",LastTalkedToBy)
Global("Missy2","LOCALS",0)~ THEN BEGIN 12 // from:
  SAY #40231 /* ~Take a hike, honey. Even if you had a coat, I sure wouldn't handle it! You think I want to be poisoned by a drow?! As IF!~ */
  IF ~~ THEN DO ~SetGlobal("Missy2","LOCALS",1)~ EXIT
END

IF ~!NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
Name("Yoshimo",LastTalkedToBy)
Global("Missy3","LOCALS",0)~ THEN BEGIN 13 // from:
  SAY #40232 /* ~HEY! Hey, you! I know your type... you just keep your eyes off my coats, okay? I got a dagger here with your weaselly little eyes all over it!~ */
  IF ~~ THEN DO ~SetGlobal("Missy3","LOCALS",1)~ EXTERN ~YOSHJ~ 36
END

IF ~!NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
Name("Jan",LastTalkedToBy)
Global("Missy4","LOCALS",0)~ THEN BEGIN 14 // from:
  SAY #40234 /* ~What now?! Are you gonna give me a coat, shorty, or do I have to knock you over the head, huh? You think I got nothing better to do?!~ */
  IF ~~ THEN DO ~SetGlobal("Missy4","LOCALS",1)~ EXTERN ~JANJ~ 89
END

IF ~~ THEN BEGIN 15 // from:
  SAY #40237 /* ~Aaaauuugh! Never mind, never mind! I don't want your coat!~ */
  IF ~~ THEN EXTERN ~JANJ~ 91
END

IF ~True()~ THEN BEGIN 16 // from:
  SAY #40239 /* ~What?! Are you bothering me AGAIN?! If you don't have a coat, don't hang around here! Or... or maybe you're scoping out my coats, huh? You think you're gonna steal 'em? You think so, huh?! Well, FORGET IT!~ */
  IF ~~ THEN EXIT
END
