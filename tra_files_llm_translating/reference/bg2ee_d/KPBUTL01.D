// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPBUTL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPBUTL01~

IF ~GlobalLT("kprevolt","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 0 // from:
  SAY #40166 /* ~Greetings, my <PRO_LADYLORD>. I am the new butler, Metigo. May I say how proud I am to work for such a benevolent and well-liked <PRO_LADYLORD>? It is a good thing that you continue this keep's traditions.~ */
  IF ~~ THEN EXIT
END

IF ~Global("kprevolt","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 1 // from:
  SAY #40167 /* ~Greetings to you, my <PRO_LADYLORD>. I am Metigo, the new butler that has been hired. I look forward to a long and fruitful service for you, and I trust you will be satisfied with my efforts.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("kprevolt","GLOBAL",0)
GlobalLT("kprevolt","GLOBAL",6)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 2 // from:
  SAY #40168 /* ~(Ahem!) Greetings, my <PRO_LADYLORD>. I am Metigo, your butler. I understand there has been some unrest amongst the populace of the area. A shame, really.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("kprevolt","GLOBAL",5)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 3 // from:
  SAY #40169 /* ~I am Metigo, my <PRO_LADYLORD>... your butler. It is a terrible thing that you have driven the people of the area to this state. Consider this my immediate resignation.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 4 // from:
  SAY #40170 /* ~Greetings, honored guest. I am Metigo, the butler of this keep. If you are in need of anything, do not hesitate to ring for me, yes?~ */
  IF ~~ THEN EXIT
END
