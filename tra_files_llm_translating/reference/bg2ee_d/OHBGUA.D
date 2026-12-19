// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBGUA.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBGUA~

IF ~  GlobalLT("OHB_FOOD_FIGHT","oh8100",4)
RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #90512 /* ~Get to the banquet hall 'fore I get prickly on yer arse, performer.~ */
  IF ~~ THEN REPLY #90513 /* ~Where am I?~ */ GOTO 5
  IF ~~ THEN REPLY #90514 /* ~Let me out! I don't belong here!~ */ GOTO 6
  IF ~~ THEN REPLY #90515 /* ~Very well.~ */ EXIT
END

IF ~  GlobalLT("OHB_FOOD_FIGHT","oh8100",4)
RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #90516 /* ~You heard the orders. Get to the banquet hall!~ */
  IF ~~ THEN REPLY #90513 /* ~Where am I?~ */ GOTO 5
  IF ~~ THEN REPLY #90514 /* ~Let me out! I don't belong here!~ */ GOTO 6
  IF ~~ THEN REPLY #90515 /* ~Very well.~ */ EXIT
END

IF ~  GlobalLT("OHB_FOOD_FIGHT","oh8100",4)
RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #90517 /* ~Keep moving. The banquet hall's straight ahead.~ */
  IF ~~ THEN REPLY #90513 /* ~Where am I?~ */ GOTO 5
  IF ~~ THEN REPLY #90514 /* ~Let me out! I don't belong here!~ */ GOTO 6
  IF ~~ THEN REPLY #90515 /* ~Very well.~ */ EXIT
END

IF ~  GlobalLT("OHB_FOOD_FIGHT","oh8100",4)
RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #90518 /* ~Think you're too good to follow orders? Think again. Move.~ */
  IF ~~ THEN REPLY #90513 /* ~Where am I?~ */ GOTO 5
  IF ~~ THEN REPLY #90514 /* ~Let me out! I don't belong here!~ */ GOTO 6
  IF ~~ THEN REPLY #90515 /* ~Very well.~ */ EXIT
END

IF ~  GlobalLT("OHB_FOOD_FIGHT","oh8100",4)
RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #90519 /* ~There's nothing here for you, performer. Be on your way!~ */
  IF ~~ THEN REPLY #90513 /* ~Where am I?~ */ GOTO 5
  IF ~~ THEN REPLY #90514 /* ~Let me out! I don't belong here!~ */ GOTO 6
  IF ~~ THEN REPLY #90515 /* ~Very well.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0 1.0 2.0 3.0 4.0
  SAY #90520 /* ~Tartle said to say nothing 'til you meet the boss. Off with ya!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1 1.1 2.1 3.1 4.1
  SAY #90521 /* ~Really? I've never heard THAT before. Take it up with the boss. You'll meet him in the banquet hall.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,1)
~ THEN BEGIN 7 // from:
  SAY #100656 /* ~Move along, performer.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,2)
~ THEN BEGIN 8 // from:
  SAY #100657 /* ~Watch your mouth. You may be tough in the arena, but we run things over here.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,3)
~ THEN BEGIN 9 // from:
  SAY #100658 /* ~Oh! It's YOU! Hey, could I get your autograph?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,4)
~ THEN BEGIN 10 // from:
  SAY #100659 /* ~Back off, performer. There's one of you and dozens of us.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,5)
~ THEN BEGIN 11 // from:
  SAY #100660 /* ~Hey, shouldn't you be training or something? Beat it!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,6)
~ THEN BEGIN 12 // from:
  SAY #100661 /* ~I could have been a gladiator if it weren't for this bum knee.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,7)
~ THEN BEGIN 13 // from:
  SAY #100662 /* ~Tell it to someone who cares. I've got a job to do.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,8)
~ THEN BEGIN 14 // from:
  SAY #100663 /* ~I'm here to guard, not chat.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,9)
~ THEN BEGIN 15 // from:
  SAY #100664 /* ~Hey, think you could show me some of those moves you use in the arena?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
!HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(10,10)
~ THEN BEGIN 16 // from:
  SAY #100665 /* ~Left, right, left, right, left, right...~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(4,1)
~ THEN BEGIN 17 // from:
  SAY #100661 /* ~I could have been a gladiator if it weren't for this bum knee.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(4,2)
~ THEN BEGIN 18 // from:
  SAY #100662 /* ~Tell it to someone who cares. I've got a job to do.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(4,3)
~ THEN BEGIN 19 // from:
  SAY #100663 /* ~I'm here to guard, not chat.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
Global("ohb_finale","global",0)
HasItemEquiped("ohbnoshu",LastTalkedToBy)
RandomNum(4,4)
~ THEN BEGIN 20 // from:
  SAY #100665 /* ~Left, right, left, right, left, right...~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
GlobalGT("ohb_finale","global",0)
RandomNum(4,1)
~ THEN BEGIN 21 // from:
  SAY #100658 /* ~Oh! It's YOU! Hey, could I get your autograph?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
GlobalGT("ohb_finale","global",0)
RandomNum(4,2)
~ THEN BEGIN 22 // from:
  SAY #100661 /* ~I could have been a gladiator if it weren't for this bum knee.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
GlobalGT("ohb_finale","global",0)
RandomNum(4,3)
~ THEN BEGIN 23 // from:
  SAY #100664 /* ~Hey, think you could show me some of those moves you use in the arena?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHB_FOOD_FIGHT","oh8100",3)
GlobalGT("ohb_finale","global",0)
RandomNum(4,4)
~ THEN BEGIN 24 // from:
  SAY #100665 /* ~Left, right, left, right, left, right...~ */
  IF ~~ THEN EXIT
END
