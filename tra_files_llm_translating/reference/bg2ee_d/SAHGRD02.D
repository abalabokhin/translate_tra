// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHGRD02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHGRD02~

IF ~Global("sahkngjob","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #46751 /* ~Many of your kind have died well on the end of my blade, and their meat has tasted all the better for the victory. I shall not kill you, however, until the most exalted one commands it.~ */
  IF ~~ THEN EXIT
END

IF ~Global("sahkngjob","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #46752 /* ~The exiles deserved their fate, and we shall remain strong now that they are gone. You have done well, <RACE>... for a surface beast.~ */
  IF ~~ THEN EXIT
END
