// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFTOW03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFTOW03~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #43622 /* ~Oh no! It's the druid they arrested! He's come to get me! Eeek!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,90)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #43623 /* ~Oh, I know that... that it must have been very difficult. To save us from the beasts, I mean. But... but we are no better off. Not so long as those genies hoard our very food...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #43624 /* ~Thank the gods that the animals have stopped attacking! One day, those awful druids sent a horde of rats through the town. I... the memory still makes me shiver.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
Global("geniesgone","GLOBAL",1)
OR(2)
!InParty("Cernd")
!See("Cernd")
~ THEN BEGIN 3 // from:
  SAY #43625 /* ~Go away! Just go away!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~Global("geniesgone","GLOBAL",0)
!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
~ THEN BEGIN 4 // from:
  SAY #43626 /* ~Excuse me, but I really shouldn't be talking to you. There's... there's nothing to buy in Trademeet anymore, and no one has money to sell. So... you'd be better off just leaving!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #43627 /* ~If only something could be done now about the founding families. The Lurraxols and the Alibakkars have been feuding for years... and yet the council does nothing about it!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #43628 /* ~You will always be a welcome sight here in this town, <SIRMAAM>. Maybe they'll build a statue of you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")~ THEN BEGIN 7 // from:
  SAY #43629 /* ~Did you know... a few friends of mine have gone out to the old witch in the woods and haven't come back? I've bought phials from her before... I wonder what's wrong?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")~ THEN BEGIN 8 // from:
  SAY #43630 /* ~I heard that a few people have disappeared lately right out of the city... and they're saying that it wasn't from the animals either! Oh, I wish Waukeen would return to us...~ */
  IF ~~ THEN EXIT
END
