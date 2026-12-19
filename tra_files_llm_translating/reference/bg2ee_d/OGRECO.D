// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OGRECO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OGRECO~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15754 /* ~Can you perhaps tell me something of the Shadow Thieves here in Athkatla?~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #15753 /* ~Do you know anything of the Cowled Wizards?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
