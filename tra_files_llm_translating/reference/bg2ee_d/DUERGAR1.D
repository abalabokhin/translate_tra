// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DUERGAR1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DUERGAR1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11902 /* ~Wh-what?! By the Exile, the prisoners have escaped! Between invading thieves and the loss of <CHARNAME>, the master will not be pleased. Come, gray ones, we must be stopping them!~ [DWARF03] */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
