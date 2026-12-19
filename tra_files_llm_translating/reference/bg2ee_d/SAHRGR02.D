// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHRGR02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHRGR02~

IF ~Global("villynatyjob","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #46756 /* ~Do not fail us, surfacer. I would sooner see us fight the mad Ixilthetocal on our own... but the honored Villynaty commands otherwise.~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #46757 /* ~You are indeed the ones sent by Sekolah's prophecy. Our race harbors a long memory, <RACE>... you shall not be forgotten in the City-of-Caverns.~ */
  IF ~~ THEN EXIT
END

IF ~Global("villynatyjob","GLOBAL",0)
PartyHasItem("misc8q")~ THEN BEGIN 2 // from:
  SAY #46758 /* ~Speak to the most honored prince, <RACE>. Speak not to me.~ */
  IF ~~ THEN EXIT
END
