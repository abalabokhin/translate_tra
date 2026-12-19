// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLCENT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLCENT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #27121 /* ~Ho, citizen! On orders of the council, I accuse you of crimes against Amn.~ */
  IF ~~ THEN REPLY #27123 /* ~I'm sure this is all a misunderstanding. Couldn't we work something out?~ */ GOTO 1
  IF ~~ THEN REPLY #27124 /* ~Come and die, little soldier!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27125 /* ~Perhaps. Maybe a "fine" of 1,000 gp would suffice. If you get out of Athkatla, that is.~ */
  IF ~PartyGoldGT(999)
~ THEN REPLY #27127 /* ~We have a deal. Here is your "fine."~ */ GOTO 3
  IF ~PartyGoldLT(1000)
~ THEN REPLY #27128 /* ~I haven't the funds for such a "fine."~ */ GOTO 2
  IF ~~ THEN REPLY #27129 /* ~That is a most unreasonable bribe.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 1.2
  SAY #27131 /* ~Then we shall have to do this the hard way.~ */
  IF ~~ THEN DO ~CreateCreatureObject("AMNLEG1",Myself,0,0,0)
CreateCreatureObject("AMNLEG1",Myself,0,0,0)
CreateCreatureObject("AMNLEG1",Myself,0,0,0)
CreateCreatureObject("AMNLEG1",Myself,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #27132 /* ~This forgives your crimes but momentarily. I suggest that you leave the city.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
