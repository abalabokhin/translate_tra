// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KNIGHT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KNIGHT~

IF ~NumDeadGT("NobleOrder",4)
~ THEN BEGIN 0 // from:
  SAY #29920 /* ~You may have defeated us for now, but the Knights of the Most Noble Order of the Radiant Heart will return!~ */
  IF ~~ THEN DO ~SetGlobalTimer("CDMostNobleOrder","GLOBAL",ONE_DAY)
SetGlobal("SPRITE_IS_DEADNobleOrder","GLOBAL",0)
SetGlobal("MostNobleOrder","GLOBAL",0)
~ EXIT
END
