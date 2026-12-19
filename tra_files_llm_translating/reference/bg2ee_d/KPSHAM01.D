// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPSHAM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPSHAM01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #39963 /* ~Intruders! TorGal shall be pleased with the gift of your corpse... I do so regret that I shall have to dirty my hands in obtaining it.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
