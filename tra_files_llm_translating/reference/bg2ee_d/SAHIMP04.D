// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHIMP04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHIMP04~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49705 /* ~I am Khelben, a wizard of great power... one of the rulers of the finest city of the north. I need the item that supplies my fondest name... and an extra leg as I walk forth.~ */
  IF ~Global("KhelbenItem","LOCALS",1)~ THEN EXIT
  IF ~Global("KhelbenItem","LOCALS",0)~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #49707 /* ~I give to you this pendant of silver, for it belongs to another. Place it around the neck of one who is sister but not mother.~ */
  IF ~~ THEN DO ~GiveItemCreate("misc9n",LastTalkedToBy,0,0,0)
SetGlobal("KhelbenItem","LOCALS",1)~ EXIT
END
