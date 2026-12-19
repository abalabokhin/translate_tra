// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHRGR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHRGR01~

IF ~Global("villynatyjob","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #46753 /* ~If we must rely on a surface creature to end our exile into the depths, then so be it. If you betray the honored Villynaty's trust, however, you shall die at the point of my spear.~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #46754 /* ~Our exile has ended. You are truly Sekolah's favored, sent to us as the prophecy has declared. Strange... that a surface being as small as yourself could be so powerful...~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",0)
PartyHasItem("misc8q")~ THEN BEGIN 2 // from:
  SAY #46755 /* ~I will only trust you and let you live, surfacer, if the most honored Villynaty commands it. You must speak to him first.~ */
  IF ~~ THEN EXIT
END
