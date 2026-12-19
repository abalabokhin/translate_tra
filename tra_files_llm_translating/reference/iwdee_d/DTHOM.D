// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTHOM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTHOM~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21658 /* ~Why, welcome to Lonelywood, friends. Your faces don't look familiar to me. Then again, my eyes aren't what they used to be. Heh. Name's Thom, Thom Farold.~ */
  IF ~~ THEN REPLY #21659 /* ~Well met, Thom. I'm <GABBER>. What do you do in Lonelywood?~ */ GOTO 1
  IF ~  !Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21660 /* ~That's a nice boat you have out there.~ */ GOTO 2
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21660 /* ~That's a nice boat you have out there.~ */ GOTO 3
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~~ THEN REPLY #21663 /* ~Well met, Thom, but I must be leaving. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21664 /* ~I drink a lot of ale, mostly. Between tankards, I try to earn a living building boats. Small boats, usually. Big ones aren't much use around here. Lots of ice, rocks.~ */
  IF ~  !Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21665 /* ~What about the boat outside? It's bigger than the others.~ */ GOTO 2
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21665 /* ~What about the boat outside? It's bigger than the others.~ */ GOTO 3
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~~ THEN REPLY #21668 /* ~Interesting, but I must be going. Farewell, Thom.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21669 /* ~Oh, yeah, I've been workin' on her for quite a spell. She'll be done in a while. Maybe then Young Ned can take you out on the lake. Do it myself, but my eyes aren't too good anymore.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 6
  IF ~~ THEN REPLY #21672 /* ~Thank you, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #21673 /* ~Yep, she's the biggest one yet. Just finished her. If you want, I guess Young Ned could take you out on the lake. Real pretty this time of year.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 6
  IF ~~ THEN REPLY #21672 /* ~Thank you, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.0 3.0 10.2
  SAY #21677 /* ~Aw, shoot. I never paid much attention to nothin' in town. I guess there's some political nonsense goin' on, but I don't give a hoot. Same goes for this "barbarian" talk. They aren't gonna do anything.~ */
  IF ~~ THEN REPLY #21678 /* ~Why do you think that?~ */ GOTO 7
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 6
  IF ~~ THEN REPLY #21672 /* ~Thank you, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1 3.1 4.1 7.0 10.0
  SAY #21682 /* ~Whatcha wanna know 'bout that for?! Listen here, sonny, that place is *haunted*. Young Ned once stepped foot on it and he said he heard a scream! Stay away, y'hear?~ */
  IF ~~ THEN REPLY #21683 /* ~Okay, Thom, I'll stay away.~ */ GOTO 8
  IF ~~ THEN REPLY #21684 /* ~Sorry, Thom, but I need to get to the Burial Isle.~ */ GOTO 9
  IF ~~ THEN REPLY #21685 /* ~I must take my leave now, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.2 3.2 4.2 7.1 10.1
  SAY #21686 /* ~Whatcha wanna know 'bout that for?! Listen here, missy, that place is *haunted*. Think Young Ned once stepped foot on it and he said he heard a scream! Stay away, y'hear?~ */
  IF ~~ THEN REPLY #21683 /* ~Okay, Thom, I'll stay away.~ */ GOTO 8
  IF ~~ THEN REPLY #21684 /* ~Sorry, Thom, but I need to get to the Burial Isle.~ */ GOTO 9
  IF ~~ THEN REPLY #21685 /* ~I must take my leave now, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #21689 /* ~Those lump-heads out on the plain been threatenin' to attack the Ten Towns for years now. Lotta empty threats, you ask me.~ */
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 6
  IF ~~ THEN REPLY #21672 /* ~Thank you, Thom. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.0
  SAY #21692 /* ~Good. Place is full 'a dead barbarians anyway. No reason to go out there.~ */
  IF ~~ THEN REPLY #21693 /* ~Farewell, Thom.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1 6.1
  SAY #21694 /* ~Oh... well... tumbledy fiddlesticks! If you're dead set on gettin' out there, I suppose Young Ned can find the way.~ */
  IF ~~ THEN REPLY #21672 /* ~Thank you, Thom. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #21695 /* ~Welcome back. What can old Thom help you with now?~ */
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #21670 /* ~Do you know anything about the Burial Isle?~ */ GOTO 6
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~~ THEN REPLY #21698 /* ~Nothing right now. Farewell, Thom.~ */ EXIT
END
