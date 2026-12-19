// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAYSMG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAYSMG01~

IF ~~ THEN BEGIN 0 // from:
  SAY #31726 /* ~Tolerated, eh? You better be able to back your words up, big man. You're going to die trying to take my turf.~ */
  IF ~~ THEN EXTERN ~KAYPAL02~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #59858 /* ~Hah! What, are you trying to convince me that you're still part of the Order, eh, Reynald? You still think you're some kind of goody-goody paladin, eh?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #59859 /* ~You know what I hear? I hear you lost your paladin-hood due to some moxie that seduced and used you like a patsy! What was her name now? Celestine, wasn't it?~ */
  IF ~~ THEN EXTERN ~KAYPAL02~ 14
END
