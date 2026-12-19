// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WINTHR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WINTHR3~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20526 /* ~Uh uhh, stay right where ye are. Wipe the sleep from yer eyes and ye'll see me little friend, a sharp little number right at this here lassie's throat. I would'nay want to... SLIP.~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)~ EXIT
END
