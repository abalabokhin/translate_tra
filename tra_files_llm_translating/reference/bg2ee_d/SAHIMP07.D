// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHIMP07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHIMP07~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49717 /* ~I am Drizzt, a drow who left my hated home below to become a hero true. I require something with which I have vanquished many, one of two.~ */
  IF ~Global("DrizztItem","LOCALS",1)~ THEN EXIT
  IF ~Global("DrizztItem","LOCALS",0)~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #49718 /* ~I give you a helmet here... a symbol, so I'm told, of rulership on the surface land in a city far north and cold.~ */
  IF ~~ THEN DO ~GiveItemCreate("misc9p",LastTalkedToBy,0,0,0)
SetGlobal("DrizztItem","LOCALS",1)~ EXIT
END
