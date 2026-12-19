// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHIMP03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHIMP03~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49700 /* ~I am Elminster... you know me, friend, as the oldest wizard to have walked the land. In my heart, I am but an old man... and I require an item to while away time's sand.~ */
  IF ~Global("ElminsterItem","LOCALS",1)~ THEN EXIT
  IF ~Global("ElminsterItem","LOCALS",0)~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #49702 /* ~I give to you this curved sword; I am too old to fight. Give it to another warrior, one whose skin is black as night.~ */
  IF ~~ THEN DO ~GiveItemCreate("misc9q",LastTalkedToBy,0,0,0)
SetGlobal("ElminsterItem","LOCALS",1)~ EXIT
END
