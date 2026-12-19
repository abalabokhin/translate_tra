// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRONHO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRONHO~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #1457 /* ~Pathetic. Still you hang on to your little grudges. You have wasted your life, fool.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6270 /* ~Odd. Given your lineage, I would have thought you capable of anything. (Damned, I wish they would just do as I say.)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9210 /* ~Oh certainly, Lord Keldorn. Lady Maria is—is in her chambers. I... I will fetch her for you.~ */
  IF ~~ THEN EXIT
END
