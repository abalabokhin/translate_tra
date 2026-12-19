// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHRGR03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHRGR03~

IF ~Global("villynatyjob","GLOBAL",2)
RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #46759 /* ~You have our thanks, surfacer. Sekolah's prophecy has come true, and our race has been saved. The drow and illithids shall rue the day of your coming!~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",2)
RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #46760 /* ~I bow before the prophesied ones. You are strong indeed... stronger than we might have thought small surface ones to be.~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",2)
RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #46761 /* ~You shall always be welcome in the City-of-Caverns, surface creature.~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",2)
RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #46762 /* ~The most exalted Villynaty will lead us to the days when the City-of-Caverns was teeming with our race and Sekolah was proud!~ */
  IF ~~ THEN EXIT
END
