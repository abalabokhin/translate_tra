// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGUS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGUS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4719 /* ~Welcome, friend. I am Brother Gus, faithful servant of Ilmater. Be at peace, for you are in the care of the One Who Endures.~ */
  IF ~  Global("Know_Ferg","GLOBAL",1)
~ THEN REPLY #4728 /* ~Has anyone ever told you that you look a lot like Brother Ferg, the priest outside?~ */ DO ~SetGlobal("Know_Gus","GLOBAL",1)
~ GOTO 5
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #4729 /* ~Greetings. I am in need of a healer. Could you help me?~ */ DO ~SetGlobal("Know_Gus","GLOBAL",1)
~ GOTO 1
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #4730 /* ~Greetings. I am in need of a healer. I was told to speak with a Sister Calliana.~ */ DO ~SetGlobal("Know_Gus","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ DO ~SetGlobal("Know_Gus","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1 6.0 7.0
  SAY #4732 /* ~Ah... blessed are those in need. You've come to the right place, friend. Revered Sister Calliana can tend to your wounds and provide what few curatives we have left in our humble temple. You may find her at prayer upon the altar.~ */
  IF ~~ THEN REPLY #4733 /* ~What few curatives you have left? Don't tell me you're running out?~ */ DO ~SetGlobal("Know_Calliana","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ DO ~SetGlobal("Know_Calliana","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 6.1 7.1
  SAY #4735 /* ~Of course. Revered Sister Calliana is at prayer upon the altar. She is more than capable of tending to your wounds. She can also offer you what few curatives we have left in our humble temple.~ */
  IF ~~ THEN REPLY #4733 /* ~What few curatives you have left? Don't tell me you're running out?~ */ GOTO 3
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #4739 /* ~I'm afraid so. The good people of Kuldahar have suffered greatly of late. In sharing their burdens, we have nearly exhausted our supply of potions and antidotes. Though I hear tell that one might find such items elsewhere in town.~ */
  IF ~~ THEN REPLY #4740 /* ~Really? Where?~ */ GOTO 4
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #34538 /* ~The Gnome, Oswald Fiddlebender, is known to dabble in alchemy. He lives in that... contraption on the ridge above this temple. It is also rumored that Orrick the mage possesses certain arcane items. He's a bit of recluse, though. He lives in a small tower on the far side of town, to the west.~ */
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ DO ~SetGlobal("Know_Oswald","GLOBAL",1)
SetGlobal("Know_Orrick","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0
  SAY #4746 /* ~Yes, on numerous occasions. It is not really much of a coincidence... considering that we are twins.~ */
  IF ~~ THEN REPLY #4833 /* ~Really? I just figured all you priests of Ilmater looked alike.~ */ GOTO 6
  IF ~~ THEN REPLY #4834 /* ~Well, that explains it, then. I was just curious.~ */ GOTO 6
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #4838 /* ~Yes... well, is there some way I may be of assistance to you, friend?~ */
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #4729 /* ~Greetings. I am in need of a healer. Could you help me?~ */ GOTO 1
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #4730 /* ~Greetings. I am in need of a healer. I was told to speak with a Sister Calliana.~ */ GOTO 2
  IF ~~ THEN REPLY #4841 /* ~I don't think so. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 7 // from:
  SAY #4997 /* ~You have returned. How may I help ease your suffering?~ */
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #5001 /* ~Greetings, Brother Gus. I am in need of a healer. Could you help me?~ */ GOTO 1
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #5003 /* ~Greetings, Brother Gus. I am in need of a healer. Is Sister Calliana about?~ */ GOTO 2
  IF ~~ THEN REPLY #5005 /* ~Nothing today, Gus. Keep up the good work. Farewell.~ */ EXIT
END
